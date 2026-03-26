From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] edmarketconnector: add addonLibs
Date: Thu, 26 Mar 2026 18:52:55 +0000
Message-ID: <497541.c4137427048@nixpkgs.nixlore.dev>
In-Reply-To: <497541@nixpkgs.nixlore.dev>
References: <497541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497541#issuecomment-4137427048
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the existing plugins, simply adding sqlalchemy to the buildInputs might be enough for most users. Alternatively, they could maybe use the ExploData with vendored sqlalchemy ? But I don't know if that works on NixOS.
