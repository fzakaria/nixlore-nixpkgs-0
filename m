From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: fix systemd-ask-password detection
Date: Fri, 27 Nov 2026 09:33:14 +0000
Message-ID: <582293.c7214817105@nixpkgs.nixlore.dev>
In-Reply-To: <582293@nixpkgs.nixlore.dev>
References: <582293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582293#issuecomment-7214817105
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should drop `systemdLibs` instead here, as I see no point in having **both** in the closure of `openvpn`.  **Or** ideally this tiny utility would get split out somehow.
