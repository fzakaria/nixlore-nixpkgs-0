From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: call first line of commit message "subject" instead of "summary"
Date: Wed, 18 Nov 2026 22:39:54 +0000
Message-ID: <589262.rc4621847383@nixpkgs.nixlore.dev>
In-Reply-To: <589262.patch.be9ad5588f3a@nixpkgs.nixlore.dev>
References: <589262@nixpkgs.nixlore.dev> <589262.patch.be9ad5588f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589262#discussion_r4621847383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -976,7 +976,7 @@ The following situations are fully or partially exempt:
>  
>  * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
>  
> -* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
> +* Any form of automation (including LLMs) may be used to generate the title (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.

Actually that thing is called "subject" or "subject line":

```suggestion
* Any form of automation (including LLMs) may be used to generate the subject (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
```

See for example https://git-scm.com/docs/git-for-each-ref.html#Documentation/git-for-each-ref.txt-contentssubject
