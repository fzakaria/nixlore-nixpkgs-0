From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Fri, 03 Jul 2026 16:42:07 +0000
Message-ID: <516530.c4878097125@nixpkgs.nixlore.dev>
In-Reply-To: <516530@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#issuecomment-4878097125
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 It has been a while, but iirc we cannot escape the `$` if it is the first character in the value, but we can still escape it if it is anywhere else in the string.

Moved to draft since I want to make changes (see https://github.com/NixOS/nixpkgs/pull/310616#issuecomment-4379187692), but was waiting for a reply from the author of the other PR.
Seems like they haven't replied in a while, so I'll go ahead and make the changes here to get this ready for merge.
