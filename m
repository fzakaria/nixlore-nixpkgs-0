From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.25.1 -> 3.26.0
Date: Mon, 03 Nov 2025 16:57:50 +0000
Message-ID: <455460.c3481556909@nixpkgs.nixlore.dev>
In-Reply-To: <455460@nixpkgs.nixlore.dev>
References: <455460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455460#issuecomment-3481556909
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broke musl. 

CC @LunNova @LordGrimmauld

Is there a representative derivation we could add to `passthru.tests` that would help me detect this before merge? For staging changes, I tend to build only the package and the package's test attribute, as doing more isn't representative of the PR's impact on buildability, usually.
