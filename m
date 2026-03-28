From: "Laurids33" <Laurids33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opera: init at 129.0.5823.28
Date: Sat, 28 Mar 2026 20:59:16 +0000
Message-ID: <504489.c4148802908@nixpkgs.nixlore.dev>
In-Reply-To: <504489@nixpkgs.nixlore.dev>
References: <504489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504489#issuecomment-4148802908
X-GitHub-Login: Laurids33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All linting and vet checks are passing. Evaluation and builds are failing on CI due to the unfree license, which is expected. I have tested the build locally with NIXPKGS_ALLOW_UNFREE=1 and verified that the browser starts and video playback (H.264) works correctly.
