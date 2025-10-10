From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualisation.libvirtd.enable=true shellcheck error
Date: Fri, 10 Oct 2025 15:17:39 +0000
Message-ID: <449989.c3390722354@nixpkgs.nixlore.dev>
In-Reply-To: <449989@nixpkgs.nixlore.dev>
References: <449989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449989#issuecomment-3390722354
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably have `systemd.enableStrictShellChecks = true`, right? I don't see how this could fail otherwise
