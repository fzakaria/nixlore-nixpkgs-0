From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Mon, 09 Nov 2026 10:00:00 +0000
Message-ID: <584791.c6737232040@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6737232040
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you testing with `--temp-basedir/-T`? What do you get with
> 
> ```
> curl https://dv-g3b-emudhra.we-have-a-problem.com/
> ```
> 
> instead?

@rnhmjoj I added -T, also the curl command outputs:

```
@ curl https://dv-g3b-emudhra.we-have-a-problem.com/
curl: (60) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
```

Sidenote: I suggest you to look at https://nixos.org/community and talk elsewhere, like on Matrix, I'm avaliable there too
