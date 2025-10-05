From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Sun, 05 Oct 2025 17:36:19 +0000
Message-ID: <448901.c3369207278@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3369207278
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All right, then. Seems there are some issues with tests on Darwin. I will remove Darwin support for now, as I cannot sensibly debug this without a Darwin machine. If anyone can help, feel free to check and verify whether everything works on Darwin.

Also, can someone check whether logging in to Atuin Hub works? I do not have keyring setup so I cannot log in. See Atuin forum [discussion](https://forum.atuin.sh/t/nixos-derivation/1054/24) for context on logging in to Atuin Hub.
