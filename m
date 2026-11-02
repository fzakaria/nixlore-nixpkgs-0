From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Mon, 02 Nov 2026 13:26:17 +0000
Message-ID: <580322.c6578319877@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6578319877
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dec05eba and @Mistyttm. I don't think we should use the static flag because that will introduce a lot of maintenance overhead to make it work in the sandbox. Reimplemented what the static build does and created an update script to accommodate. Can you test again Misty? It should be complete functionality.
