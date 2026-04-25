From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Sat, 25 Apr 2026 02:06:34 +0000
Message-ID: <513120.c4317507502@nixpkgs.nixlore.dev>
In-Reply-To: <513120@nixpkgs.nixlore.dev>
References: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120#issuecomment-4317507502
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why should chef-cli have its own `update.sh` script? This feels like a maintenance burden if it's something used by a single package. Should all packages have an update script? I wonder if there's something that could be used here which would be more reusable, or if something exists already that is in use by other ruby packages...
