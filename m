From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Wed, 28 Oct 2026 19:37:23 +0000
Message-ID: <482818.c6478747205@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-6478747205
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were talking about this in the security-discussions matrix room. Would be good to see this added. I got it building, running tests, and cmake module detected. Upstream's install directory seperation is pretty confusing and trying to reconcile their legacy build infra with CMake's built-in GNU install dir infra, so it needed some massaging.
