From: "JustScreaMy" <JustScreaMy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: argocd
Date: Sat, 14 Feb 2026 16:59:17 +0000
Message-ID: <490442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490442
X-GitHub-Login: JustScreaMy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Try to open a shell with the package `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -p argocd`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/unstable/nixpkgs.argocd.x86_64-linux/all

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l6grc139kackqyrz4qh4phm3fwh9gkbs-source/ui
source root is ui
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing yarnConfigHook
Validating consistency between /build/ui/yarn.lock and /nix/store/9m5yp0vgsrsm349flx8nziy8vmgi9r0a-offline/yarn.lock
2445c2445
<   resolved "git+https://github.com/argoproj/argo-ui.git#6d8ee8b016bf2e1fa81b646cf625f4d0887dd06a"
---
>   resolved "git+https://github.com/argoproj/argo-ui.git#5cf36101733ce43eed57242a12389f2a7e40bd2b"
2453d2452
<     minimatch "5.1.6"
2722,2725c2721,2724
< body-parser@~1.20.3:
<   version "1.20.4"
<   resolved "https://registry.yarnpkg.com/body-parser/-/body-parser-1.20.4.tgz#f8e20f4d06ca8a50a71ed329c15dccad1cdc547f"
<   integrity sha512-ZTgYYLMOXY9qKU/57FAo8F+HA2dGX7bqGc71txDRC1rS4frdFI5R7NhluHxH6M0YItAP0sHB4uqAOcYKxO6uGA==
---
> body-parser@1.20.3:
>   version "1.20.3"
>   resolved "https://registry.yarnpkg.com/body-parser/-/body-parser-1.20.3.tgz#1953431221c6fb5cd63c4b36d53fab0928e548c6"
>   integrity sha512-7rAxByjUMqQ3/bHJy7D6OGXvx/MMc4IqBn/X0fcM1QUcAItpZrBEYhWGem+tzXH90c+G01ypMcYJBO9Y30203g==
2727c2726
<     bytes "~3.1.2"
---
>     bytes "3.1.2"
2731,2736c2730,2735
<     destroy "~1.2.0"
<     http-errors "~2.0.1"
<     iconv-lite "~0.4.24"
<     on-finished "~2.4.1"
<     qs "~6.14.0"
<     raw-body "~2.5.3"
---
>     destroy "1.2.0"
>     http-errors "2.0.0"
>     iconv-lite "0.4.24"
>     on-finished "2.4.1"
>     qs "6.13.0"
>     raw-body "2.5.2"
2738c2737
<     unpipe "~1.0.0"
---
>     unpipe "1.0.0"
2836c2835
< bytes@~3.1.2:
---
> bytes@3.1.2:
3224c3223
< content-disposition@~0.5.4:
---
> content-disposition@0.5.4:
3246,3249c3245,3248
< cookie-signature@~1.0.6:
<   version "1.0.7"
<   resolved "https://registry.yarnpkg.com/cookie-signature/-/cookie-signature-1.0.7.tgz#ab5dd7ab757c54e60f37ef6550f481c426d10454"
<   integrity sha512-NXdYc3dLr47pBkpUCHtKSwIOQXLVn8dZEuywboCOJY/osA0wFSLlSawr3KN8qXJEyX66FcONTH8EIlVuK0yyFA==
---
> cookie-signature@1.0.6:
>   version "1.0.6"
>   resolved "https://registry.yarnpkg.com/cookie-signature/-/cookie-signature-1.0.6.tgz#e303a882b342cc3ee8ca513a79999734dab3ae2c"
>   integrity sha512-QADzlaHc8icV8I7vbaJXJwod9HWYp8uCqf1xa4OfNu1T7JVxQIrUgOWtHdNDtPiywmFbiS12VjotIXLrKM3orQ==
3251,3254c3250,3253
< cookie@~0.7.1:
<   version "0.7.2"
<   resolved "https://registry.yarnpkg.com/cookie/-/cookie-0.7.2.tgz#556369c472a2ba910f2979891b526b3436237ed7"
<   integrity sha512-yki5XnKuf750l50uGTllt6kKILY4nQ1eNIQatoXEByZ5dWgnKqbnqmTrBE5B4N7lrMJKQ2ytWMiTO2o0v6Ew/w==
---
> cookie@0.6.0:
>   version "0.6.0"
>   resolved "https://registry.yarnpkg.com/cookie/-/cookie-0.6.0.tgz#2798b04b071b0ecbff0dbb62a505a8efa4e19051"
>   integrity sha512-U71cyTamuh1CRNCfpGY6to28lxvNwPG4Guz/EVjgf3Jmzv0vlDp1atT9eS5dDjMYHucpHbWns6Lwf3BKz6svdw==
3541c3540
< depd@2.0.0, depd@~2.0.0:
---
> depd@2.0.0:
3551c3550
< destroy@1.2.0, destroy@~1.2.0:
---
> destroy@1.2.0:
3961,3970d3959
< es-set-tostringtag@^2.1.0:
<   version "2.1.0"
<   resolved "https://registry.yarnpkg.com/es-set-tostringtag/-/es-set-tostringtag-2.1.0.tgz#f31dbbe0c183b00a6d26eb6325c810c0fd18bd4d"
<   integrity sha512-j6vWzfrGVfyXxge+O0x5sh6cvxAog0a/4Rdd2K36zCMV5eJ+/+tOAngRO8cODMNWbVRdVlmGZQL2YS3yR8bIUA==
<   dependencies:
<     es-errors "^1.3.0"
<     get-intrinsic "^1.2.6"
<     has-tostringtag "^1.0.2"
<     hasown "^2.0.2"
< 
4436,4438c4425,4427
<   version "4.22.1"
<   resolved "https://registry.yarnpkg.com/express/-/express-4.22.1.tgz#1de23a09745a4fffdb39247b344bb5eaff382069"
<   integrity sha512-F2X8g9P1X7uCPZMA3MVf9wcTqlyNp7IhH5qPCI0izhaOIYXaW9L535tGA3qmjRzpH+bZczqq7hVKxTR4NWnu+g==
---
>   version "4.20.0"
>   resolved "https://registry.yarnpkg.com/express/-/express-4.20.0.tgz#f1d08e591fcec770c07be4767af8eb9bcfd67c48"
>   integrity sha512-pLdae7I6QqShF5PnNTCVn4hI91Dx0Grkn2+IAsMTgMIKuQVte2dN9PeGSSAME2FR8anOhVA62QDIUaWVfEXVLw==
4442,4443c4431,4432
<     body-parser "~1.20.3"
<     content-disposition "~0.5.4"
---
>     body-parser "1.20.3"
>     content-disposition "0.5.4"
4445,4446c4434,4435
<     cookie "~0.7.1"
<     cookie-signature "~1.0.6"
---
>     cookie "0.6.0"
>     cookie-signature "1.0.6"
4452,4454c4441,4443
<     finalhandler "~1.3.1"
<     fresh "~0.5.2"
<     http-errors "~2.0.0"
---
>     finalhandler "1.2.0"
>     fresh "0.5.2"
>     http-errors "2.0.0"
4457c4446
<     on-finished "~2.4.1"
---
>     on-finished "2.4.1"
4459c4448
<     path-to-regexp "~0.1.12"
---
>     path-to-regexp "0.1.10"
4461c4450
<     qs "~6.14.0"
---
>     qs "6.11.0"
4464,4465c4453,4454
<     send "~0.19.0"
<     serve-static "~1.16.2"
---
>     send "0.19.0"
>     serve-static "1.16.0"
4467c4456
<     statuses "~2.0.1"
---
>     statuses "2.0.1"
4583,4586c4572,4575
< finalhandler@~1.3.1:
<   version "1.3.2"
<   resolved "https://registry.yarnpkg.com/finalhandler/-/finalhandler-1.3.2.tgz#1ebc2228fc7673aac4a472c310cc05b77d852b88"
<   integrity sha512-aA4RyPcd3badbdABGDuTXCMTtOneUCAYH/gxoYRTZlIJdF0YPWuGqiAsIrhNnnqdXGswYk6dGujem4w80UJFhg==
---
> finalhandler@1.2.0:
>   version "1.2.0"
>   resolved "https://registry.yarnpkg.com/finalhandler/-/finalhandler-1.2.0.tgz#7d23fe5731b207b4640e4fcd00aec1f9207a7b32"
>   integrity sha512-5uXcUVftlQMFnWC9qu/svkWv3GTd2PfUhK/3PLkYNAe7FbqJMt3515HaxE6eRL74GdsriiwujiawdaB1BpEISg==
4589c4578
<     encodeurl "~2.0.0"
---
>     encodeurl "~1.0.2"
4591c4580
<     on-finished "~2.4.1"
---
>     on-finished "2.4.1"
4593c4582
<     statuses "~2.0.2"
---
>     statuses "2.0.1"
4668,4670c4657,4659
<   version "4.0.4"
<   resolved "https://registry.yarnpkg.com/form-data/-/form-data-4.0.4.tgz#784cdcce0669a9d68e94d11ac4eea98088edd2c4"
<   integrity sha512-KrGhL9Q4zjj0kiUt5OO4Mr/A/jlI2jDYs5eHBpYHPcBEVSiipAvn2Ko2HnPe20rmcuuvMHNdZFp+4IlGTMF0Ow==
---
>   version "4.0.0"
>   resolved "https://registry.yarnpkg.com/form-data/-/form-data-4.0.0.tgz#93919daeaf361ee529584b9b31664dc12c9fa452"
>   integrity sha512-ETEklSGi5t0QMZuiXoA/Q6vcnxcLQP5vdugSpuAyi6SVGi2clPPp+xgEhuMaHC+zGgn31Kd235W35f7Hykkaww==
4674,4675d4662
<     es-set-tostringtag "^2.1.0"
<     hasown "^2.0.2"
4698c4685
< fresh@0.5.2, fresh@~0.5.2:
---
> fresh@0.5.2:
5169,5179d5155
< http-errors@~2.0.0, http-errors@~2.0.1:
<   version "2.0.1"
<   resolved "https://registry.yarnpkg.com/http-errors/-/http-errors-2.0.1.tgz#36d2f65bc909c8790018dd36fb4d93da6caae06b"
<   integrity sha512-4FbRdAX+bSdmo4AUFuS0WNiPz8NgFt+r8ThgNWmlrjQjt1Q7ZR9+zTlce2859x4KSXrwIsaeTqDoKQmtP8pLmQ==
<   dependencies:
<     depd "~2.0.0"
<     inherits "~2.0.4"
<     setprototypeof "~1.2.0"
<     statuses "~2.0.2"
<     toidentifier "~1.0.1"
< 
5256a5233,5239
> iconv-lite@0.4.24:
>   version "0.4.24"
>   resolved "https://registry.yarnpkg.com/iconv-lite/-/iconv-lite-0.4.24.tgz#2022b4b25fbddc21d2f524974a474aafe733908b"
>   integrity sha512-v3MXnZAcvnywkTUEZomIActle7RXXeedOR31wwl7VlyoXO4Qi9arvSenNQWne1TcRwhCL1HwLI21bEqdpj8/rA==
>   dependencies:
>     safer-buffer ">= 2.1.2 < 3"
> 
5264,5270d5246
< iconv-lite@~0.4.24:
<   version "0.4.24"
<   resolved "https://registry.yarnpkg.com/iconv-lite/-/iconv-lite-0.4.24.tgz#2022b4b25fbddc21d2f524974a474aafe733908b"
<   integrity sha512-v3MXnZAcvnywkTUEZomIActle7RXXeedOR31wwl7VlyoXO4Qi9arvSenNQWne1TcRwhCL1HwLI21bEqdpj8/rA==
<   dependencies:
<     safer-buffer ">= 2.1.2 < 3"
< 
5344c5320
< inherits@2, inherits@2.0.4, inherits@^2.0.1, inherits@^2.0.3, inherits@~2.0.3, inherits@~2.0.4:
---
> inherits@2, inherits@2.0.4, inherits@^2.0.1, inherits@^2.0.3, inherits@~2.0.3:
6273,6276c6249,6252
< js-yaml@^4.1.0, js-yaml@^4.1.1:
<   version "4.1.1"
<   resolved "https://registry.yarnpkg.com/js-yaml/-/js-yaml-4.1.1.tgz#854c292467705b699476e1a2decc0c8a3458806b"
<   integrity sha512-qQKT4zQxXl8lLwBtHMWwaTcGfFOZviOJet3Oy/xmGk2gZH677CJM9EvtfdSkgWcATZhj/55JZ0rmy3myCT5lsA==
---
> js-yaml@^4.1.0:
>   version "4.1.0"
>   resolved "https://registry.yarnpkg.com/js-yaml/-/js-yaml-4.1.0.tgz#c1fb65f8f5017901cdd2c951864ba18458a10602"
>   integrity sha512-wpxZs9NoxZaJESJGIZTyDEaYpl0FKSA+FB9aJiyemKhMwkxQg63h4T1KJgUGHpTqPDNRcmmYLugrRjJlBtWvRA==
6631,6633c6607,6609
<   version "2.19.1"
<   resolved "https://registry.yarnpkg.com/min-document/-/min-document-2.19.1.tgz#7083ad4bc8879a6eba6516688e9f5d91d32e2d23"
<   integrity sha512-8lqe85PkqQJzIcs2iD7xW/WSxcncC3/DPVbTOafKNJDIMXwGfwXS350mH4SJslomntN2iYtFBuC0yNO3CEap6g==
---
>   version "2.19.0"
>   resolved "https://registry.yarnpkg.com/min-document/-/min-document-2.19.0.tgz#7bd282e3f5842ed295bb748cdd9f1ffa2c824685"
>   integrity sha1-e9KC4/WELtKVu3SM3Z8f+iyCRoU=
6642,6648d6617
< minimatch@5.1.6, minimatch@^5.0.1:
<   version "5.1.6"
<   resolved "https://registry.yarnpkg.com/minimatch/-/minimatch-5.1.6.tgz#1cfcb8cf5522ea69952cd2af95ae09477f122a96"
<   integrity sha512-lKwV/1brpG6mBUFHtb7NUmtABCb2WZZmm2wNiOA5hAb8VdCS4B3dtMWyvcoViccwAW/COERjXLt0zP1zXUN26g==
<   dependencies:
<     brace-expansion "^2.0.1"
< 
6655a6625,6631
> minimatch@^5.0.1:
>   version "5.1.6"
>   resolved "https://registry.yarnpkg.com/minimatch/-/minimatch-5.1.6.tgz#1cfcb8cf5522ea69952cd2af95ae09477f122a96"
>   integrity sha512-lKwV/1brpG6mBUFHtb7NUmtABCb2WZZmm2wNiOA5hAb8VdCS4B3dtMWyvcoViccwAW/COERjXLt0zP1zXUN26g==
>   dependencies:
>     brace-expansion "^2.0.1"
> 
6823,6825c6799,6801
<   version "1.3.2"
<   resolved "https://registry.yarnpkg.com/node-forge/-/node-forge-1.3.2.tgz#d0d2659a26eef778bf84d73e7f55c08144ee7750"
<   integrity sha512-6xKiQ+cph9KImrRh0VsjH2d8/GXA4FIMlgU4B757iI1ApvcyA9VlouP0yZJha01V+huImO+kKMU7ih+2+E14fw==
---
>   version "1.3.0"
>   resolved "https://registry.yarnpkg.com/node-forge/-/node-forge-1.3.0.tgz#37a874ea723855f37db091e6c186e5b67a01d4b2"
>   integrity sha512-08ARB91bUi6zNKzVmaj3QO7cr397uiDT2nJ63cHjyNtCTWIgvS47j3eT0WfzUwS9+6Z5YshRaoasFkXCKrIYbA==
6854,6857c6830,6833
< normalize-url@4.5.1:
<   version "4.5.1"
<   resolved "https://registry.yarnpkg.com/normalize-url/-/normalize-url-4.5.1.tgz#0dd90cf1288ee1d1313b87081c9a5932ee48518a"
<   integrity sha512-9UZCFRHQdNrfTpGg8+1INIg93B6zE0aXMVFkw1WFwvO4SlZywU6aLg5Of0Ap/PgcbSw4LNxvMWXMeugwMCX0AA==
---
> normalize-url@4.3.0:
>   version "4.3.0"
>   resolved "https://registry.yarnpkg.com/normalize-url/-/normalize-url-4.3.0.tgz#9c49e10fc1876aeb76dba88bf1b2b5d9fa57b2ee"
>   integrity sha512-0NLtR71o4k6GLP+mr6Ty34c5GA6CMoEsncKJxvQd8NzPxaHRJNnb5gZE8R1XF4CPIS7QPHLJ74IFszwtNVAHVQ==
7020c6996
< on-finished@2.4.1, on-finished@~2.4.1:
---
> on-finished@2.4.1:
7219a7196,7200
> path-to-regexp@0.1.10:
>   version "0.1.10"
>   resolved "https://registry.yarnpkg.com/path-to-regexp/-/path-to-regexp-0.1.10.tgz#67e9108c5c0551b9e5326064387de4763c4d5f8b"
>   integrity sha512-7lf7qcQidTku0Gu3YDPc8DJ1q7OOucfa/BSsIwjuh56VU7katFvuM8hULfkwB3Fns/rsVF7PwPKVw1sl5KQS9w==
> 
7227,7231d7207
< path-to-regexp@~0.1.12:
<   version "0.1.12"
<   resolved "https://registry.yarnpkg.com/path-to-regexp/-/path-to-regexp-0.1.12.tgz#d5e1a12e478a976d432ef3c58d534b9923164bb7"
<   integrity sha512-RA1GjUVMnvYFxuqovrEqZoxxW5NUZqbwKtYz/Tt7nXerk0LbLblQmrsgdeOxV5SFHf0UDggjS/bSeOZwt1pmEQ==
< 
7463c7439
< qs@^6.11.0:
---
> qs@6.11.0, qs@^6.11.0:
7470,7473c7446,7449
< qs@~6.14.0:
<   version "6.14.0"
<   resolved "https://registry.yarnpkg.com/qs/-/qs-6.14.0.tgz#c63fa40680d2c5c941412a0e899c89af60c0a930"
<   integrity sha512-YWWTjgABSKcvs/nWBi9PycY/JiPJqOD4JA6o9Sej2AtvSGarXxKC3OQSk4pAarbdQlKAh5D4FCQkJNkW+GAn3w==
---
> qs@6.13.0:
>   version "6.13.0"
>   resolved "https://registry.yarnpkg.com/qs/-/qs-6.13.0.tgz#6ca3bd58439f7e245655798997787b0d88a51906"
>   integrity sha512-+38qI9SOr8tfZ4QmJNplMUxqjbe7LKvvZgWdExBOmd+egZTtjLB67Gu0HRX3u/XOq7UU2Nx6nsjvS16Z9uwfpg==
7475c7451
<     side-channel "^1.1.0"
---
>     side-channel "^1.0.6"
7504,7512c7480,7488
< raw-body@~2.5.3:
<   version "2.5.3"
<   resolved "https://registry.yarnpkg.com/raw-body/-/raw-body-2.5.3.tgz#11c6650ee770a7de1b494f197927de0c923822e2"
<   integrity sha512-s4VSOf6yN0rvbRZGxs8Om5CWj6seneMwK3oDb4lWDH0UPhWcxwOWw5+qk24bxq87szX1ydrwylIOp2uG1ojUpA==
<   dependencies:
<     bytes "~3.1.2"
<     http-errors "~2.0.1"
<     iconv-lite "~0.4.24"
<     unpipe "~1.0.0"
---
> raw-body@2.5.2:
>   version "2.5.2"
>   resolved "https://registry.yarnpkg.com/raw-body/-/raw-body-2.5.2.tgz#99febd83b90e08975087e8f1f9419a149366b68a"
>   integrity sha512-8zGqypfENjCIqGhgXToC8aB2r7YrBX+AQAfIPs/Mlk+BtPTztOvTS01NRW/3Eh60J+a48lt8qsCzirQ6loCVfA==
>   dependencies:
>     bytes "3.1.2"
>     http-errors "2.0.0"
>     iconv-lite "0.4.24"
>     unpipe "1.0.0"
8185,8188c8161,8164
< send@0.19.0:
<   version "0.19.0"
<   resolved "https://registry.yarnpkg.com/send/-/send-0.19.0.tgz#bbc5a388c8ea6c048967049dbeac0e4a3f09d7f8"
<   integrity sha512-dW41u5VfLXu8SJh5bwRmyYUbAoSB3c9uQh6L8h/KtsFREPWpbX1lrljJo186Jc4nmci/sGUZ9a0a0J2zgfq2hw==
---
> send@0.18.0:
>   version "0.18.0"
>   resolved "https://registry.yarnpkg.com/send/-/send-0.18.0.tgz#670167cc654b05f5aa4a767f9113bb371bc706be"
>   integrity sha512-qqWzuOjSFOuqPjFe4NOsMLafToQQwBSOEpS+FwEt3A2V3vKubTquT3vmLTQpFgMXp8AlFWFuP1qKaJZOtPpVXg==
8204,8207c8180,8183
< send@~0.19.0:
<   version "0.19.1"
<   resolved "https://registry.yarnpkg.com/send/-/send-0.19.1.tgz#1c2563b2ee4fe510b806b21ec46f355005a369f9"
<   integrity sha512-p4rRk4f23ynFEfcD9LA0xRYngj+IyGiEYyqqOak8kaN0TvNmuxC2dcVeBn62GpCeR2CpWqyHCNScTP91QbAVFg==
---
> send@0.19.0:
>   version "0.19.0"
>   resolved "https://registry.yarnpkg.com/send/-/send-0.19.0.tgz#bbc5a388c8ea6c048967049dbeac0e4a3f09d7f8"
>   integrity sha512-dW41u5VfLXu8SJh5bwRmyYUbAoSB3c9uQh6L8h/KtsFREPWpbX1lrljJo186Jc4nmci/sGUZ9a0a0J2zgfq2hw==
8212c8188
<     encodeurl "~2.0.0"
---
>     encodeurl "~1.0.2"
8250,8253c8226,8229
< serve-static@~1.16.2:
<   version "1.16.2"
<   resolved "https://registry.yarnpkg.com/serve-static/-/serve-static-1.16.2.tgz#b6a5343da47f6bdd2673848bf45754941e803296"
<   integrity sha512-VqpjJZKadQB/PEbEwvFdO43Ax5dFBZ2UECszz8bQ7pi7wt//PWe1P6MN7eCnjsatYtBT6EuiClbjSWP2WrIoTw==
---
> serve-static@1.16.0:
>   version "1.16.0"
>   resolved "https://registry.yarnpkg.com/serve-static/-/serve-static-1.16.0.tgz#2bf4ed49f8af311b519c46f272bf6ac3baf38a92"
>   integrity sha512-pDLK8zwl2eKaYrs8mrPZBJua4hMplRWJ1tIFksVC3FtBEBnl8dxgeHtsaMS8DhS9i4fLObaon6ABoc4/hQGdPA==
8255c8231
<     encodeurl "~2.0.0"
---
>     encodeurl "~1.0.2"
8258c8234
<     send "0.19.0"
---
>     send "0.18.0"
8287c8263
< setprototypeof@1.2.0, setprototypeof@~1.2.0:
---
> setprototypeof@1.2.0:
8563,8567d8538
< statuses@~2.0.1, statuses@~2.0.2:
<   version "2.0.2"
<   resolved "https://registry.yarnpkg.com/statuses/-/statuses-2.0.2.tgz#8f75eecef765b5e1cfcdc080da59409ed424e382"
<   integrity sha512-DvEy55V3DB7uknRo+4iOGT5fP1slR8wQohVdknigZPMpMstaKJQWhwiYBACJE3Ul2pTnATihhBYnRhZQHGBiRw==
< 
8935c8906
< toidentifier@1.0.1, toidentifier@~1.0.1:
---
> toidentifier@1.0.1:
9198c9169
< unpipe@~1.0.0:
---
> unpipe@1.0.0, unpipe@~1.0.0:

ERROR: fetchYarnDeps hash is out of date

The yarn.lock in src is not the same as the in /nix/store/9m5yp0vgsrsm349flx8nziy8vmgi9r0a-offline.

To fix the issue:
1. Use `lib.fakeHash` as the fetchYarnDeps hash value
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the 'got: sha256-' value back into the fetchYarnDeps hash field
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@shahrukh330 @qjoly @FKouhai

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490442
