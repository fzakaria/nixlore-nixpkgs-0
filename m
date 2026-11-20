From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorscan: execute popcnt instruction on machine not supporting it.
Date: Fri, 20 Nov 2026 19:58:51 +0000
Message-ID: <590951.c7049288059@nixpkgs.nixlore.dev>
In-Reply-To: <590951@nixpkgs.nixlore.dev>
References: <590951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590951#issuecomment-7049288059
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's not good. There should be checks within the fat binary to ensure they are not executed. I'll fix the PR I linked to try and eliminate that.
