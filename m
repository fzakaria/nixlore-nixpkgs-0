From: "eduhoribe" <eduhoribe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut, losslesscut-bin: update to 3.70.2
Date: Tue, 24 Nov 2026 17:45:59 +0000
Message-ID: <592557.c7139672779@nixpkgs.nixlore.dev>
In-Reply-To: <592557@nixpkgs.nixlore.dev>
References: <592557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592557#issuecomment-7139672779
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my mistake, at a glance it felt like a "SNAPSHOT" version of it, I should have looked more into it.

Is the change for the `losslesscut-bin` package still valid?

Also, my goal was to backport both packages on the latest stable version to the release branch after this PR. If we decide to update and backport the `losslesscut-bin` package, what should be done about `losslesscut` since it does not have a commit on `master` for the `3.70.2` version?
