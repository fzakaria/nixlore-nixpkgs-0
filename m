From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xperifirm: init at 5.8.1
Date: Wed, 30 Sep 2026 16:00:15 +0000
Message-ID: <499538.c5914937595@nixpkgs.nixlore.dev>
In-Reply-To: <499538@nixpkgs.nixlore.dev>
References: <499538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499538#issuecomment-5914937595
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stripped everything GTK2-related… but I am getting a 403 at least on my end from `fetchzip` (as well as cURL).

```console
$ curl -L -I "https://xdaforums.com/attachments/xperifirm-5-8-1-by-igor-eisberg-zip.6286497/"
HTTP/2 403 
date: Wed, 30 Sep 2026 15:54:13 GMT
content-type: text/html
vary: Accept-Encoding
server: BunnyCDN-ASB1-1503
cdn-pullzone: 5795575
cdn-requestcountrycode: TH
cache-control: no-cache, no-store, max-age=0
set-cookie: bunny_shield=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/
set-cookie: bunny_shield_chk=; expires=Thu, 01 Jan 1970 00:00:00 GMT; path=/
set-cookie: bunny_shield_id_113769=f06cfc80ae8c42128611557b336c2964; path=/; secure; httponly
cdn-proxyver: 1.70
errorcode: 112
cdn-challenge: true
cdn-requestid: eaca0ea8fe95a34971959bd48db04cd2
cdn-cache: MISS
cdn-status: 403
cdn-requesttime: 0
```

It works in browser, so this might be some stupid anti-AI (which I means screw AI nonsense to be clear) that gets in the way of real users using cURL. Taking a further look at 

> NOTE: This thread is the only official source of XperiFirm!
Websites like xperifirm.com and xperifirmtool.com were not authorized to redistribute my software!
>
> — https://xdaforums.com/t/tool-xperifirm-xperia-firmware-downloader-v5-8-1.2834142/

this may need to make this be nonredistributable…
