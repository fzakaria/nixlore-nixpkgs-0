From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: PURL fetcher introduction
Date: Sat, 01 Nov 2025 13:07:12 +0000
Message-ID: <454333.c3476361938@nixpkgs.nixlore.dev>
In-Reply-To: <454333@nixpkgs.nixlore.dev>
References: <454333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454333#issuecomment-3476361938
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there was a lengthy discussion about the performance and improvements which have been implemented - in https://github.com/NixOS/nixpkgs/pull/421125

Nowhere in there is the fundamental design discussed.
This looks poorly designed to me: It's going to create a lot of garbage.
