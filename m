From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-smi: mark as broken
Date: Wed, 13 May 2026 19:07:04 +0000
Message-ID: <519885.c4444391241@nixpkgs.nixlore.dev>
In-Reply-To: <519885@nixpkgs.nixlore.dev>
References: <519885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519885#issuecomment-4444391241
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi tt-umd, which tt-smi will be needing, is blocked by #494239 which is blocked by #518530 unless someone has a different solution around the nanobind problem. The tt-umd python side is being implemented in #517344.
