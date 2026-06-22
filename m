From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Mon, 22 Jun 2026 20:14:19 +0000
Message-ID: <524003.r4547759075@nixpkgs.nixlore.dev>
In-Reply-To: <524003@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#pullrequestreview-4547759075
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was a mechanical engineer in university, and I am familiar with OpenFOAM from then, though never used it myself (I studied controls and dynamical systems). So looking at this was a fun little throwback for me to that time. It does build, though I'm not sure how to set it up to do anything after building, so it just complains about config files not being found.
```
--> FOAM FATAL ERROR: (openfoam-2512)
cannot find file "/home/rsmyth/nixpkgs/system/controlDict"

    From virtual Foam::autoPtr<Foam::ISstream> Foam::fileOperations::uncollatedFileOperation::readStream(Foam::regIOobject&, const Foam::fileName&, const Foam::word&, bool) const
    in file global/fileOperations/uncollatedFileOperation/uncollatedFileOperation.C at line 629.

FOAM exiting
```
my guess is that's expected though.

Output hash for reproducibility check:
`sha256-sIC/XXVS943fKxZybpE2g9JZpfoFd8BQ+d+OO2pyJAM=`
generated with `nix hash path result/`

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
