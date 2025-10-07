From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-4 -> 7.1.2-5
Date: Tue, 07 Oct 2025 07:24:39 +0000
Message-ID: <449279.c3375544272@nixpkgs.nixlore.dev>
In-Reply-To: <449279@nixpkgs.nixlore.dev>
References: <449279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449279#issuecomment-3375544272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the passthru tests are failing on this version, but not on 7.1.2-3. I didn't check 7.1.2-4 because it wasn't cached and I couldn't fetch it.

They didn't fail on 7.1.2-4. We should have reverted the bump to 7.1.2-4 or included a fix for img2pdf in this PR. Please open a new PR for the latter.
