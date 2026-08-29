From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ceph: Module 'cephadm' has failed dependency: loading asyncssh library:No module named 'asyncssh'
Date: Sat, 29 Aug 2026 18:53:40 +0000
Message-ID: <557347.c5464235595@nixpkgs.nixlore.dev>
In-Reply-To: <557347@nixpkgs.nixlore.dev>
References: <557347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557347#issuecomment-5464235595
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I also prefer the declarative approach and do not use cephadm.

That said, if anybody provides a fix for the dependency, I'll support that in case anybody wants to use the nix-built Ceph for non-NixOS use cases where cephadm might work.

Aug 29, 2026 19:54:34 Katze ***@***.***>:

> 
>      [Image]*benaryorg* left a comment (NixOS/nixpkgs#557347)[https://github.com/NixOS/nixpkgs/issues/557347#issuecomment-5463957485]
>     
> 
> /cephadm/ itself is a tool which manages /systemd/ units to run OCI containers via /podman/ or /docker/.
> Since NixOS does manage units on a read-only filesystem with no persistence layer for runtime units (AFAIK), /cephadm/ does not and cannot work by design.
> 
> If you intend to run the OCI containers in any other way than via /cephadm/-managed systemd units, you are not using /cephadm/ anymore.
> NixOS and /cephadm/ are, to the best of my knowledge, mutually exclusive.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/issues/557347?email_source=notifications&email_token=AADBRLZ7DKPZQUZNB3RW4LD5MMKFJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNBWGM4TKNZUHA22M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#issuecomment-5463957485], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AADBRL6XJ733D3BNHMGNGY35MMKFJAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUZDONZRGM2DOMJRUF3AE].
> Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for iOS[https://github.com/notifications/mobile/ios/AADBRL5KT2NCF34EU7NXP6L5MMKFJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNBWGM4TKNZUHA22M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJKTGN5XXIZLSL5UW64Y] and Android[https://github.com/notifications/mobile/android/AADBRL6DZXYO3EYJDR4ZOG35MMKFJA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKNBWGM4TKNZUHA22M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI]. Download it today!
> You are receiving this because you were mentioned.
> [Tracking image][https://github.com/notifications/beacon/AADBRL3R7YDJ6I5RMO2EQNL5MMKFJBFCNFSM6AAAAAC6NORRX6WGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTYAAAAACRNNL7W2M4TFMFZW63VHNVSW45DJN5XA.gif]
>
