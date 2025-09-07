From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ament-cmake-core-jazzy: init at 2.5.4-1
Date: Sun, 07 Sep 2025 18:50:15 +0000
Message-ID: <435794.c3263969355@nixpkgs.nixlore.dev>
In-Reply-To: <435794@nixpkgs.nixlore.dev>
References: <435794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435794#issuecomment-3263969355
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it makes its use in later parts of the code cleaner, and it means that it can be `.override`n without overriding the entire package set. The argument against it is that if something is added to the top level with that name it could break stuff. It's totally up to you which one you pick though and shouldn't be blocking either way.
