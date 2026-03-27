From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: Allow openbao service sockets to be accessed by other services
Date: Fri, 27 Mar 2026 09:27:37 +0000
Message-ID: <496820.c4141274707@nixpkgs.nixlore.dev>
In-Reply-To: <496820@nixpkgs.nixlore.dev>
References: <496820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496820#issuecomment-4141274707
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Sounds good. Since no other files are in `/run/openbao` it is free to be 0755. I've incorporated this solution to my PR and removed the `DynamicUser=` option.
