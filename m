From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker2: 2.250914.1 -> 2.251106.7
Date: Sun, 09 Nov 2025 00:07:18 +0000
Message-ID: <459903.c3507200484@nixpkgs.nixlore.dev>
In-Reply-To: <459903@nixpkgs.nixlore.dev>
References: <459903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459903#issuecomment-3507200484
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package-lock.json is not always necessarily updated when the package.json is modified. We would only have failing builds if the dependencies in package.json were updated but the package-lock.json was not, which from a brief glance through recent commits does not appear to be the case.
