From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Tue, 09 Dec 2025 22:15:32 +0000
Message-ID: <445841.c3634520299@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3634520299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Project's invoking `pip` [here](https://github.com/snowflakedb/snowflake-cli/blob/1caafee58fd1a8ae6d8788c33b86f637c263a29e/src/snowflake/cli/_plugins/snowpark/package_utils.py#L223) (`python -m pip <do stuff>` pattern).

Or even better, patch the source to hardcode the path to the pip executable here.
