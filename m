From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: fix build with CMake 4
Date: Sun, 05 Oct 2025 21:51:44 +0000
Message-ID: <448902.c3369354997@nixpkgs.nixlore.dev>
In-Reply-To: <448902@nixpkgs.nixlore.dev>
References: <448902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448902#issuecomment-3369354997
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient your ollama-rocm failure is because hipblaslt isn't cached yet and that building in a github actions run is doomed due to resource requirements
