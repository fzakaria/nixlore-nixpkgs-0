From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfding
Date: Fri, 17 Jul 2026 23:42:02 +0000
Message-ID: <542916.c5008563822@nixpkgs.nixlore.dev>
In-Reply-To: <542916@nixpkgs.nixlore.dev>
References: <542916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542916#issuecomment-5008563822
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think this is because django [got removed from the pythonRelaxDeps in the backport](https://github.com/NixOS/nixpkgs/pull/540436/changes/c8b934ca9824cc2931a24ccf748c3eaff58a951c#diff-e295a50973cad3bd2277cc932f9ddae3b4e494d1f813b88714058e31ff87d82bL135)
