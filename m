From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Tue, 14 Oct 2025 16:21:06 +0000
Message-ID: <445078.c3402688582@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3402688582
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt applications on drawin include a sandbox profile, so they don't work with sandbox = true

And I suspect lib3mf run into OOM error based on the log
