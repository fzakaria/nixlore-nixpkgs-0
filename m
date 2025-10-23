From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jart-jsoncpp: init at 0-unstable-2025-10-25
Date: Thu, 23 Oct 2025 18:37:46 +0000
Message-ID: <454770.c3438555803@nixpkgs.nixlore.dev>
In-Reply-To: <454770@nixpkgs.nixlore.dev>
References: <454770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454770#issuecomment-3438555803
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh i see double-conversion is a Google library.
is it duplicated in the json.cpp codebase?

Is there any modifications in your version that are different from upstream?
Can I somehow configure cmake to use it if it's provided by the system instead?

It already exists in nixpkgs
https://search.nixos.org/packages?channel=25.05&show=double-conversion&query=double-conversion


Last option would be to manually prune it from the lib folder and have the pkg-config point to the nixpkgs one instead.
