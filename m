From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Sat, 12 Sep 2026 20:02:41 +0000
Message-ID: <560081.c5648345415@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5648345415
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the default for codegen units is 16: https://doc.rust-lang.org/rustc/codegen-options/index.html#codegen-units (rustfs overrides this to one, and we reset it back to the default) - maybe a code comment to explain this?
