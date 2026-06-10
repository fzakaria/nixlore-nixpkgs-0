From: "Silzinc" <Silzinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: missing build-ids for shared objects
Date: Wed, 10 Jun 2026 07:08:22 +0000
Message-ID: <530223.c4667553185@nixpkgs.nixlore.dev>
In-Reply-To: <530223@nixpkgs.nixlore.dev>
References: <530223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530223#issuecomment-4667553185
X-GitHub-Login: Silzinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some trial and error:
- Proton does not pick the dGPU if I launch steam with the iGPU.
- I have no idea why but using gpu offload from the commandline works on bash, not on fish. If I launch steam from bash with the offload prefix, everything goes fine (until the driver eventually crashes but that's a separate issue).

I have not tried nouveau, I'd rather avoid given what I heard of its performance... I'll just get away with the fact that this is a my-machine problem. 

To whoever reading this issue, please make sure not to buy nvidia hardware for your personal devices.
