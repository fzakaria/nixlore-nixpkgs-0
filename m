From: "mart-w" <mart-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ufbt: init at 0.2.6
Date: Thu, 02 Apr 2026 20:05:36 +0000
Message-ID: <504844.c4180197639@nixpkgs.nixlore.dev>
In-Reply-To: <504844@nixpkgs.nixlore.dev>
References: <504844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504844#issuecomment-4180197639
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the feedback; now I'm seeing if I can't get automatic updates set up as well.

I tried incorporating the project’s unit tests, but unfortunately their approach is to run the application on the command line and then check that the toolchain directory looks as expected. So not only would I have to figure out how to get the FHS-wrapped application on the PATH of the test runner, but even if I managed to do that, it would require internet access to pull the SDKs.
