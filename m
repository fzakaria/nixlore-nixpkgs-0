From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Tue, 03 Nov 2026 19:02:14 +0000
Message-ID: <579213.c6612887887@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#issuecomment-6612887887
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask why you enabled hardening for the KVM build? We actually discourage this (this was discussed in some detail over here: https://github.com/cyberus-technology/virtualbox-kvm/issues/61#issuecomment-3855072957). Given that only `/dev/kvm` is involved and should be managed using standard ACL, I don't see a need for this.
