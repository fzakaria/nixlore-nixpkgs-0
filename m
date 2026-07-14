From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: fix omalloc on aarch64-darwin
Date: Tue, 14 Jul 2026 04:29:09 +0000
Message-ID: <541486.c4965401067@nixpkgs.nixlore.dev>
In-Reply-To: <541486@nixpkgs.nixlore.dev>
References: <541486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541486#issuecomment-4965401067
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the better fix! I tested a build that uses this fix instead of my edits to singular, and I can still get `sage` working. Let us take this one. The remaining necessary changes are just the ntl threading and the ECL dynamic linking change.
