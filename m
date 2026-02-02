From: "cyrusknopf" <cyrusknopf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingdb: init at 1.20
Date: Mon, 02 Feb 2026 17:32:47 +0000
Message-ID: <485369.c3836661211@nixpkgs.nixlore.dev>
In-Reply-To: <485369@nixpkgs.nixlore.dev>
References: <485369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485369#issuecomment-3836661211
X-GitHub-Login: cyrusknopf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @roquess @drupol

On removing `external/aws-sdk-cpp`, and then replacing this with the `aws-sdk-cpp` from Nix build inputs: I believe the nixpkgs version will be a different version of the AWS SDK to that which we have checked out as a submodule in `external`.

I will try to see how much of a problem that will be, however I wondered what the motivation for removing the `external/aws-sdk-cpp` directory but not `external/faiss*`, since `faiss` is also added as a build input. I believe there are similar versioning issues with the version of FAISS we use.

For reference of the versioning concerns:
- `external/aws-sdk-cpp` version: 1.11.0
- `external/faiss-1.13.1`
https://lazamar.co.uk/nix-versions/?channel=nixpkgs-unstable&package=aws-sdk-cpp
