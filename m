From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Incus
Date: Wed, 25 Feb 2026 12:31:53 +0000
Message-ID: <493849.c3958954511@nixpkgs.nixlore.dev>
In-Reply-To: <493849@nixpkgs.nixlore.dev>
References: <493849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493849#issuecomment-3958954511
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was caused by transitive Python dependencies related to sphinx. These are now fixed via #493406, and incus builds successfully on master again.
