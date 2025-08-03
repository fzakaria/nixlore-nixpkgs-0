From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Sun, 03 Aug 2025 12:55:39 +0000
Message-ID: <430471.c3148405960@nixpkgs.nixlore.dev>
In-Reply-To: <430471@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#issuecomment-3148405960
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 what is the increase in closure size by enabling it? If it's small, we should enable it by default. I added the `withJanus` option specifically for the pikvm use-case. In nixpkgs we tend to make packages like `ustreamerMinimal` if we want to disable all the `withX` options.
