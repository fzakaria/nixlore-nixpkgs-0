From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlp: 1.9.1 -> 1.10.2
Date: Fri, 10 Jul 2026 21:56:54 +0000
Message-ID: <537098.c4939851028@nixpkgs.nixlore.dev>
In-Reply-To: <537098@nixpkgs.nixlore.dev>
References: <537098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537098#issuecomment-4939851028
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW from the patch notes it look like dbus-python is no longer needed by tlp-pd in 1.10 so that can probably be removed from its buildPythonApplication dependency list.
