From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renovate: 43.214.1 -> 44.13.1
Date: Tue, 04 Aug 2026 02:17:21 +0000
Message-ID: <549005.c5173839846@nixpkgs.nixlore.dev>
In-Reply-To: <549005@nixpkgs.nixlore.dev>
References: <549005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549005#issuecomment-5173839846
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to generate warnings for generating `renovate-config.json`, because re2 apparently gets removed because of the `pnpm i` call happing after the building of re2 now
