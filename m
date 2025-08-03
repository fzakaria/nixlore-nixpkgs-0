From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Sun, 03 Aug 2025 12:36:46 +0000
Message-ID: <430471.c3148394139@nixpkgs.nixlore.dev>
In-Reply-To: <430471@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#issuecomment-3148394139
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need it for kvmd (software for pikvm) which `import ustreamer`.
So if a Python package depends on ustreamer and needs to import it, we need to enable this.
However, this is not needed in a "classic" utilization.
