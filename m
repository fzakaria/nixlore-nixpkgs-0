From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odamex: 0.9.5 -> 11.1.1; add eljamm to maintainers
Date: Sat, 08 Nov 2025 11:46:23 +0000
Message-ID: <459626.c3506475435@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626#issuecomment-3506475435
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame could you please test again? specifically, I'd like to know if [`ODAMEX_BINDIR`](https://github.com/NixOS/nixpkgs/pull/459626/files#diff-0e48580cc68988399437c0c87ebaca4d1675386b829b4ef3d09e3082f97a45e8R104) works on Darwin. You should delete the launcher's previous config file (`rm ~/.odalaunch`) and start fresh.

**Edit:** The server should be working fine under Darwin. For the record, I've been building and testing this on a [macos GitHub runner](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19191386307/job/54866297314) with [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha), which is currently limited to the console, but is better than nothing.
