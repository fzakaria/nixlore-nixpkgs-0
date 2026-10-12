From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 21:08:23 +0000
Message-ID: <512785.c6132636815@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6132636815
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herbetom Thanks for the feedback, indeed I think it's good to ask how this test is useful. Originally I wrote it to test the precedence with other modules (if you have two definition of the same precedence eval-config will die and complain), but now there is only option-default precedence definitions, I think the option precedence should no longer be a problem which renders the test useless.

@thunze Thanks a lot for the review! As Tom (the other Tom) mentioned, what do you think about the usefulness of this test?
