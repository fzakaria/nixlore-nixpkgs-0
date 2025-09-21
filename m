From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:22:52 +0000
Message-ID: <445014.c3316271859@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316271859
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like rocm is again busted.

"Illegal instruction" trying to find compiler-rt in your log. Worked for me and r-ryantm :thinking: 

Can you share your `Flags` and `model name` from your x86_64-linux builder's `lscpu` output?
