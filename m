From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: propagate infrared-protocols
Date: Mon, 06 Apr 2026 14:59:37 +0000
Message-ID: <507279.c4192946597@nixpkgs.nixlore.dev>
In-Reply-To: <507279@nixpkgs.nixlore.dev>
References: <507279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507279#issuecomment-4192946597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an "entity platform requirement": https://github.com/home-assistant/core/blob/2026.4.1/script/gen_requirements_all.py#L476
Our `dependencies` come with a comment

> Only packages required in pyproject.toml

so we should decide whether to put everything in `requirements.txt` there or revert this.
