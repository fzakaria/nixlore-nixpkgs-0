From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: install policy templates on linux
Date: Thu, 30 Apr 2026 17:42:08 +0000
Message-ID: <515063.c4354750805@nixpkgs.nixlore.dev>
In-Reply-To: <515063@nixpkgs.nixlore.dev>
References: <515063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515063#issuecomment-4354750805
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally had install in https://github.com/NixOS/nixpkgs/commit/0f02b9a4633201369ae2ea84c188b7918d2949db but I realized the current packaging already installs the policy files into $out, and I didn't feel like refactoring the rest of the install phase just to prevent duplication.
