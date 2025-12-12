From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: init at 4.6.5
Date: Fri, 12 Dec 2025 11:51:16 +0000
Message-ID: <466747.c3646171918@nixpkgs.nixlore.dev>
In-Reply-To: <466747@nixpkgs.nixlore.dev>
References: <466747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466747#issuecomment-3646171918
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great effort! Can you give a bit more context about this:

> all qbit_manage config options must be defined or it will try to write to the config which will not work if it in the nix store.

All the available options seem a bit overwhelming at the moment. I'd prefer a set of necessary options and leave the rest for the user to input. But from your description it sounds like this is not an option?
