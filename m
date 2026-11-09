From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2pdf: 0.9.0 -> 0.9.1
Date: Mon, 09 Nov 2026 19:07:43 +0000
Message-ID: <585629.c6748876361@nixpkgs.nixlore.dev>
In-Reply-To: <585629@nixpkgs.nixlore.dev>
References: <585629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585629#issuecomment-6748876361
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, I found that some Rust repos push tags but do not publish GitHub releases.
This upstream version has the same problem.

https://github.com/ilaborie/html2pdf/blob/05e339eb739384a66f21e8ca5da7fed908f7aa03/.github/workflows/release.yml#L67
https://github.com/ewhauser/shuck/blob/8611d2df10b457d864e040168dd53513cc92f57d/.github/workflows/release.yml#L69

This seems to be related to https://github.com/axodotdev/cargo-dist/pull/2555.
