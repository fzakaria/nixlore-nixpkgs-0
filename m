From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 1.57.4 -> 1.59.1
Date: Sun, 05 Apr 2026 05:17:00 +0000
Message-ID: <506775.c4188307509@nixpkgs.nixlore.dev>
In-Reply-To: <506775@nixpkgs.nixlore.dev>
References: <506775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506775#issuecomment-4188307509
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The past four releases were mostly minor. One thing that stands out is this:
- `encrypt` and `set` now create a `.env` file if one does not exist (https://github.com/dotenvx/dotenvx/pull/771)
  - pass --no-create to prevent file creation
