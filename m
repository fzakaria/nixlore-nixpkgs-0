From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot_2_3: mark insecure
Date: Fri, 20 Nov 2026 18:50:37 +0000
Message-ID: <590955.c7047904716@nixpkgs.nixlore.dev>
In-Reply-To: <590955@nixpkgs.nixlore.dev>
References: <590955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590955#issuecomment-7047904716
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, the module and its `services.dovecot2.package` also still default to
`pkgs.dovecot_2_3` for `stateVersion < 26.05`.
That might be worth removing for NixOS release 26.11 (perhaps along with the
old package in a separate PR)?
