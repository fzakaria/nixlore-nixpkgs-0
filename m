From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Wed, 07 Oct 2026 11:47:09 +0000
Message-ID: <571274.c6037244007@nixpkgs.nixlore.dev>
In-Reply-To: <571274@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274#issuecomment-6037244007
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably do not want to duplicate llama.cpp like you did: add llama-cpp as a build input, and use its lib and dev headers.
