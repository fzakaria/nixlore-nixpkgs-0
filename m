From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init
Date: Tue, 25 Nov 2025 22:45:46 +0000
Message-ID: <462287.c3577906773@nixpkgs.nixlore.dev>
In-Reply-To: <462287@nixpkgs.nixlore.dev>
References: <462287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462287#issuecomment-3577906773
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous force-pushes today I refactored some docs and added a `credentialsFile` option. With secret management tools like agenix it's cumbersome and ugly to create a new file for each secret, especially if the service starts with 4 mandatory ones. Unfortunately we lose the ability to give a helpful message to the user if those are not set.
