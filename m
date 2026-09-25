From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Fri, 25 Sep 2026 14:52:11 +0000
Message-ID: <510072.c5834434771@nixpkgs.nixlore.dev>
In-Reply-To: <510072@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#issuecomment-5834434771
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient OK. That's not really the way its used by BuildStream, but I've simplified the flake so that `buildstream` is only imported during tests.

It's not intended to be imported manually by the user.
