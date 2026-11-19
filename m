From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: disable pipe_write_cancel_ipc test
Date: Thu, 19 Nov 2026 15:56:16 +0000
Message-ID: <588949.r5978479052@nixpkgs.nixlore.dev>
In-Reply-To: <588949@nixpkgs.nixlore.dev>
References: <588949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588949#pullrequestreview-5978479052
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `pipe_write_cancel_after_close` also have the same kind of fragility (https://github.com/libuv/libuv/pull/5384). Should we also disabling that?
