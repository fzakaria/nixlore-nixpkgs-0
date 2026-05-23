From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Sat, 23 May 2026 15:18:28 +0000
Message-ID: <519925.c4525782944@nixpkgs.nixlore.dev>
In-Reply-To: <519925@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#issuecomment-4525782944
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the motivation for the ugly devcxx hack elsewhere... "Until python3Packages stop abusing propagation"

On 23 May 2026 08:36:29 UTC, "Gaétan Lepage" ***@***.***> wrote:
>GaetanLepage left a comment (NixOS/nixpkgs#519925)
>
>> Can you add the following to prevent a runtime dependency on torch's dev output?
>
>Why not, but ideally we would need to patch all packages that have `torch` in their `dependencies` right?
>What's the point of doing it for two of them if end users will likely be pulling `torch.dev` because of a random other package anyway?
>(Maybe I'm missing something).
>
