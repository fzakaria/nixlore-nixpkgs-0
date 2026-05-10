From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sun, 10 May 2026 13:01:09 +0000
Message-ID: <481379.rc3214883257@nixpkgs.nixlore.dev>
In-Reply-To: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev> <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#discussion_r3214883257
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -241,6 +242,66 @@ in
>      in
>      dir: lib.flatten (internalFunc dir);
>  
> +  /**
> +    Given a directory and some condition, return a flattened list of all files that matched the condition.

I would like to use present tense and provide a short less technical overview first before going into mechanical details.
 
```suggestion
    Lists files conditionally from a directory tree. 

    Given a `directory` and a `condition`, returns a flat list of all files that matched the `condition`.
```

What do you think?

Also note that i removed the unspecific quantifier 'some' from 'some condition'

Tense/tone: describe and only describe. `flattened` is past tense, i replaced it with present tense: 'the list is flat' not 'flattened'
