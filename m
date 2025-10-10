From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Fri, 10 Oct 2025 14:13:28 +0000
Message-ID: <450617.c3390381330@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3390381330
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see from a short look, the github action you use actually doesn't respect the channel, but just uses the latest `nixpkgs` flakeref, which defaults to unstable. This is non obvious behavior. You could either change the local flake registry or (if the GHA allows this) use the actual channel or change the flakeref
