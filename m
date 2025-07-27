From: "Sveske-Juice" <Sveske-Juice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 23:59:26 +0000
Message-ID: <428930.c3124808254@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124808254
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually i remember that i had the same problem i think. Iirc it was because i mistakingly didn't copy the whole certificate. I missed the last "-" of the certifcate and i think i got the same error. So can you make sure that cert/key contains everything of the generated file
