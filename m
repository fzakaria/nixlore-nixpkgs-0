From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages.hipblaslt: massively reduce peak disk space usage
Date: Tue, 14 Oct 2025 06:18:20 +0000
Message-ID: <451188.c3400275689@nixpkgs.nixlore.dev>
In-Reply-To: <451188@nixpkgs.nixlore.dev>
References: <451188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451188#issuecomment-3400275689
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on much more significant rework in https://github.com/ROCm/rocm-libraries/pull/2073 Some of it is not yet ready, but I've added the items that are low risk to this patch set for further resources reduction.

See the table in https://github.com/ROCm/rocm-libraries/pull/2073 for commit by commit resource usage improvements.

We should probably land this soon since the previous attempt was extremely marginal for whether it can succeed on hydra.
