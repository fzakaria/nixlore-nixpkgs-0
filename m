From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiomisc: 18.0.37 -> 18.0.40
Date: Sun, 15 Nov 2026 01:54:21 +0000
Message-ID: <588050.c6887585447@nixpkgs.nixlore.dev>
In-Reply-To: <588050@nixpkgs.nixlore.dev>
References: <588050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588050#issuecomment-6887585447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588050`
Commit: [`b5ef1d5d0008dbf304f868c8b7231e6b0a1c4588`](https://github.com/NixOS/nixpkgs/commit/b5ef1d5d0008dbf304f868c8b7231e6b0a1c4588) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5ef1d5d0008dbf304f868c8b7231e6b0a1c4588..pull/588050/head))
Merge: [`c5b3b6972274d0ab94b709a8fc80b45f3122f1d9`](https://github.com/NixOS/nixpkgs/commit/c5b3b6972274d0ab94b709a8fc80b45f3122f1d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655846482/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqffymf8mn9g7rm5qrmxnwrl0lac07q7-python3.13-aiomisc-18.0.40 \
  /nix/store/zkxmb33444cn9w6y09vyl84chr6s83h9-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/8v36kbx4435rkzrvbk8lpcykj2y54q1m-python3.14-velbus-aio-2026.11.0-dist \
  /nix/store/26k6b0hrz6fb6kcslflxg26vj61gwlv6-powerview-2026.2.1-dist \
  /nix/store/qvh51z14b8fz75c41w8ass7k373r4m4z-python3.13-aiofile-3.12.3-dist \
  /nix/store/8zl519lhvpvm2m9n2wvhnwsfbd4qk6rb-python3.13-prefect-3.9.2-dist \
  /nix/store/n8w8310yml5gc07krwr9b384lgzhdscm-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0 \
  /nix/store/cnkdydirgc23br70634bc278276j84kj-python3.14-prefect-3.9.2-dist \
  /nix/store/bvswp1sc00jnllqggd2ikmkzxr0ppywl-python3.13-pydocket-0.28.0 \
  /nix/store/qi3abkzi9vw80jv70y0hv3v1hl2jsf8s-homeassistant-test-caldav-2026.11.1 \
  /nix/store/96dwjxbk2lpvzaj0191v0hb4mxfiyqzp-errands-46.2.10 \
  /nix/store/0qpqzmvkh4m41mqfxcapwrkz7ras413n-python3.13-caldav-3.7.0-dist \
  /nix/store/hp3niwqmh7wdrfgvypgpavw5g1nazygj-python3.13-caio-0.12.10 \
  /nix/store/hcpj63b168pm6n4n9hfsd2pjnnp25v7r-python3.14-aiomisc-18.0.40 \
  /nix/store/7l9p4qsqi4g5vj4blf0ymyd7pc10hm3f-python3.13-velbus-aio-2026.11.0 \
  /nix/store/dq5qy9dqv2rp610vc1qx286ci57k8qhn-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/kh9gichd77s9cgbcvza1r0kzic4msvb5-python3.13-aiomisc-18.0.40-dist \
  /nix/store/l649zaffccy16r0xy14akd7f4lkh8bmg-open-web-calendar-1.51 \
  /nix/store/cwqz76gxjajgk1fwsh2napaz591i2wcz-python3.14-ha-mcp-9.1.0 \
  /nix/store/x8z0hjadblbqgrlwnsgcs1yf7lxgl88h-python3.14-niquests-3.21.3-dist \
  /nix/store/gs2ad0gl3q95iwbvbcfgxm6i3z7jprgg-python3.13-velbus-aio-2026.11.0-dist \
  /nix/store/c78y0lxg6ag40rbjf9a84rhxzinyqq3i-python3.14-aiomisc-18.0.40-dist \
  /nix/store/0zd4z0d3lr8gi52m92hr3kqms42c0qgl-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/bn88rn7limkyambl1qqinxhyhrb0yn42-hindsight-api-slim-1.2.1 \
  /nix/store/zqnrz6ph9286cmskg64cj9rg526z6fci-python3.13-pydocket-0.28.0-dist \
  /nix/store/qmp4b1m0qcl4y1xrvqh2dc10c2szyn4q-oterm-0.26.0 \
  /nix/store/zh1h6d8bcnibr5d2n5449yhxw21vix75-music-assistant-2.10.11 \
  /nix/store/31gq8x7jfsm8lb20mchfnx5bnwz9rlrg-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/k8p82b3abnf559wxiggdxqjv6ziqv1d0-gtg-0.6.1 \
  /nix/store/7ybr2nxsqcs393283by67kgv4jw5877l-python3.13-caldav-3.7.0 \
  /nix/store/vndh8ja14qr4zqgmfsqxzw62agdydbgp-python3.14-caio-0.12.10-dist \
  /nix/store/8rqz55v3f8n39gw0zy3623zvxbrfd5av-python3.14-prefect-3.9.2-dist \
  /nix/store/nm0af058bpf8s5zpm9yfk6iax6pgcvql-mcp-nixos-3.0.2 \
  /nix/store/0pkwbn3l34sq7zl4yb8z3i2022y91vs5-clockenstein-2.0.3 \
  /nix/store/j02c2ll5jyp2rbg9nb1a1hs65qi5qzzm-open-web-calendar-1.51-dist \
  /nix/store/jr8jff24r48p7k3cbhzaqq21847nhj11-hindsight-api-slim-1.2.1-dist \
  /nix/store/ziv712pv8s4pfw991ak2wg871rsrmapd-pdf-mcp-1.21.0 \
  /nix/store/4frfvya3is2mzhrbbm6y1ka4p4gyp4r2-python3.14-urllib3-future-2.25.906-dist \
  /nix/store/2gzw4ibsgccjfc8m176hsszdh7hw9hqa-python3.13-niquests-3.21.3 \
  /nix/store/c6qbljy5nmnlapwm25z3vkxrr07x20j5-python3.13-urllib3-future-2.25.906 \
  /nix/store/msgviyslkkj5pq4svs1ayvawla39xl3f-python3.14-ha-mcp-9.1.0 \
  /nix/store/0z91l69jqj36vmqgy6j05nvr19his8zp-python3.14-caldav-3.7.0-dist \
  /nix/store/vfy3v6xicn93fy3b4a6r62znpsd6vl4p-python3.14-prefect-3.9.2 \
  /nix/store/vsyqwyb3paqjdal5rpdn6srqzqzdzx9p-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/c7l5hrnkymf6iy386k06nv0bw16zinr8-python3.14-aiofile-3.12.3-dist \
  /nix/store/r4nfva3a10v8rhjw3w4v3wwfpj4j62vv-python3.14-niquests-3.21.3 \
  /nix/store/7pjag306vyca8fygscq8nvlq5d8kk4nh-python3.14-prefect-3.9.2 \
  /nix/store/r6bd0s58dib0id1hrbjbkx6n3nbvhzca-python3.13-ha-mcp-9.1.0 \
  /nix/store/wwjxjvzp55826z9a1ql966zvjaawhhmj-python3.14-pydocket-0.28.0-dist \
  /nix/store/kpy2svh5ryqlzicsnzariv1sg2c9yhnm-python3.14-caio-0.12.10 \
  /nix/store/f9crfns4khfilf2jlzckbp12jvzp4rrz-python3.13-urllib3-future-2.25.906-dist \
  /nix/store/1b94rklwr7m022nf6252lwp4ly4w99zl-oterm-0.26.0-dist \
  /nix/store/blq6xfxz0v0jx5c6797an8j9gf84phlm-mcp-clickhouse-0.6.0-dist \
  /nix/store/i1h3invpq7qc3xv3i7wz969l508jfds6-powerview-2026.2.1 \
  /nix/store/imn41wl9yz2xw3s2p7xa1frjy10154r6-python3.13-caio-0.12.10-dist \
  /nix/store/vk77lpm9ppjqcnsy45laq2zcy2pzbf1a-python3.14-caldav-3.7.0 \
  /nix/store/4d6ixg3a9dqj3sczsd2ljxi83786xy8a-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/0ap2pwn6ib5hsn3yls1ygdffgf7pfsli-python3.14-velbus-aio-2026.11.0 \
  /nix/store/fa6awhyaw6k4s26gqg91y18aqfpbhkxs-python3.14-urllib3-future-2.25.906 \
  /nix/store/xjga4p153v4b2fg5w86rnhlarsn8xgj1-python3.13-niquests-3.21.3-dist \
  /nix/store/xbn1jqpxpsz1pmf0mb7b90zvn62rng57-calendar-cli-1.0.3 \
  /nix/store/lkk3v1spmrr0sgvfqk0w7p63a23g72ps-python3.13-aiofile-3.12.3 \
  /nix/store/czwyxlvns8a5kasf165ikx94cf5b764i-mcp-nixos-3.0.2-dist \
  /nix/store/y4j9bibrjll62ii2cw1dpr0cqk42xvd9-python3.14-pydocket-0.28.0 \
  /nix/store/hf7274fw9hhg5zivb6rasamx9asljlg9-python3.13-prefect-3.9.2 \
  /nix/store/gkirbq7v3kh4kvkr3riayb7zdr4yv02g-calendar-cli-1.0.3-dist \
  /nix/store/i9cs1x2rc7rv3xizz9sbpnaiiszh6qd1-mcp-clickhouse-0.6.0 \
  /nix/store/9mi5rs41hn95zyzb7yr14vypbclq1vkm-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/vh05qdhmxmvsfpcjf8xmaydvkabqp94z-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/yx0xj1s59nsskhgi9ckvdmrgkihkwk3x-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/sn31cn007gr0b41g0kfnn4ay3m826jhs-python3.13-ha-mcp-9.1.0-dist \
  /nix/store/9175qq1f8wdd3mkxk86y5vpx40b3xgmm-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/jq3z2s6973xnb107v84834h9y5inv3zl-pdf-mcp-1.21.0-dist \
  /nix/store/4h7phy4bwr43dwqf74q0hgfcwg5bj238-music-assistant-2.10.11-dist \
  /nix/store/xrdvz6ljl2b4vwp34r4hjh4r3qcbcjx4-homeassistant-test-velbus-2026.11.1 \
  /nix/store/45khq62nc686w43z9lrb49afgqvqqfvr-python3.14-aiofile-3.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vv3hgs3ha4l3aa1xg5xj0wsmhbcl9ar9-homeassistant-test-caldav-2026.11.1 \
  /nix/store/pcc6c93qh5jy2gnn0nz9s5rz5xxypj24-python3.13-aiomisc-18.0.40 \
  /nix/store/32wi3hzkvp7i9z670rzhvxvvnqg2dbyf-python3.14-caio-0.12.10 \
  /nix/store/hd7z6cgj0pvjawnj8vfxxfwv2c9ma6zk-homeassistant-test-velbus-2026.11.1 \
  /nix/store/qksxwrwggz25b5q4i9d1hs2l124zyiz8-clockenstein-2.0.3 \
  /nix/store/j5hrr7r0d75lw90hs4qrmq94lx2sw2dg-python3.13-caio-0.12.10 \
  /nix/store/c0ndpdqwgrwssx5cwv5p55bls0gi29kc-python3.14-aiofile-3.12.3-dist \
  /nix/store/0alkzns8m7jcyvczfa4ynxirirkva31k-python3.14-aiomisc-18.0.40 \
  /nix/store/sspnv6qnvsh9d3jywqk5w1fg5hx985bh-powerview-2026.2.1 \
  /nix/store/ksrq1ff2rgddcsh9b7gn9saja5ab1q78-powerview-2026.2.1-dist \
  /nix/store/k55s2dj598wp7x9ij1vzjaw5x3nrybka-python3.14-ha-mcp-9.1.0 \
  /nix/store/nnsdc4khfifz0l687bwfakjnwqikwa5z-python3.13-velbus-aio-2026.11.0 \
  /nix/store/p39j9cjk1qn64g45xr5rckw4zz29d5mh-python3.14-pydocket-0.28.0-dist \
  /nix/store/gbxjrv17ybc3sy32vmv7prjxgdzbjgfm-python3.13-pydocket-0.28.0 \
  /nix/store/d6rfwn21ri6k87lcp9wddfv5zxg5pb19-calendar-cli-1.0.3 \
  /nix/store/nmz21saadqff6ddn6c6l9chinkrdfi7z-mcp-nixos-3.0.2 \
  /nix/store/r1srw1hw4wx2vcichn2vma2bdpi712cy-python3.14-caio-0.12.10-dist \
  /nix/store/6jm11608badh91476frhvq8wmgyhr9bx-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/kvjf5pxbzba8pgs72dr8cixbhwa9ggd4-python3.14-aiofile-3.12.3 \
  /nix/store/i42hqknx7cc4yvrzffawjsyn00497s9l-python3.13-aiofile-3.12.3 \
  /nix/store/pklfh0j6pglzhiw3bilispi1ih5darkl-python3.14-prefect-3.9.2-dist \
  /nix/store/ix9rslkxks60j6hb9k4kl0vxfmcwv6m9-python3.14-ha-mcp-9.1.0-dist \
  /nix/store/qgv76xqps0z9kzl7hvajwi3wx0yh0mgi-python3.14-pydocket-0.28.0 \
  /nix/store/g488hviymbh6i8ccr03aa6i6nqfiw61a-python3.13-ha-mcp-9.1.0-dist \
  /nix/store/f3g3r4dk74q72ddn21ln41217dn05d5f-hindsight-api-slim-1.2.1 \
  /nix/store/fsxjx6makkcradl79dgidcism6cddj2d-python3.13-urllib3-future-2.25.906-dist \
  /nix/store/fd6ndscb93b8iavfrnyvg2fw55pinr9m-oterm-0.26.0-dist \
  /nix/store/7aqi8hdkipm2v2354x62gw9wjwbiq9z8-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/lhmw2n03b2gn88lmlfv6sncpyah6w4sh-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/xh8s8daajqsxr1qxr6p6780gz6l7hvxm-open-web-calendar-1.51-dist \
  /nix/store/5zriw55abbzzgz3a2vgmc0cb1dl8dyk1-python3.13-niquests-3.21.3-dist \
  /nix/store/4yc0g69c7nd30wmxxzy4j3383c3h1g6m-python3.13-velbus-aio-2026.11.0-dist \
  /nix/store/ks2slw6wa9p9sa0v7ib7d0nm7bnrgz9a-python3.14-homeassistant-ai-ha_mcp_tools-9.1.0 \
  /nix/store/3x7ipc5bslsz49nm528isq1sjs164bi6-python3.14-ha-mcp-9.1.0 \
  /nix/store/x12h5k25qdifkga8pilr1pplrf1idvjq-python3.14-prefect-3.9.2-dist \
  /nix/store/i8wr9ajj08x5fl08vjf542j2g350p3rd-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/sn437gbprb3qzl36ldv8s5rlj3khvvpc-python3.13-caldav-3.7.0 \
  /nix/store/91rxyr0zw79h7vck8njdg156s4511f46-python3.14-niquests-3.21.3 \
  /nix/store/wmk2jmgsy6kkik7ps6j9drbnjrlxqrah-pdf-mcp-1.21.0 \
  /nix/store/mjvlvxa6mq93fz4nf3n112jrlwhz6gy7-python3.13-aiomisc-18.0.40-dist \
  /nix/store/3l81y7r7dy3zasc7knxfjwas58q7bcxh-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/dpc5k5fy8dmdzb5yp4q09hjjwdlv2zvi-open-web-calendar-1.51 \
  /nix/store/b046mjb1cry5mwiwi3x40z8mv87psh6n-calendar-cli-1.0.3-dist \
  /nix/store/9krq61fcknq31ddpmaj0vlvz3fx82iqm-python3.14-velbus-aio-2026.11.0-dist \
  /nix/store/zmf1csc1sk6c3dhwifacgqhyq7s0l4f6-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/4kcsrdmxhx4k48sr45n633ipls7qjc7y-hindsight-api-slim-1.2.1-dist \
  /nix/store/1fmcaihvg10kh45zdfw2g0qim15dzx4b-python3.13-niquests-3.21.3 \
  /nix/store/xy2x4nvdyhidbgdxj3vg178x8bcg8lx6-oterm-0.26.0 \
  /nix/store/qq3q1mq80a6vsjii46y69wb0fh4q9320-python3.13-prefect-3.9.2 \
  /nix/store/m4q7jgry4myl4wr4nb5zwcaqs9ziv56s-python3.14-urllib3-future-2.25.906 \
  /nix/store/0kjf9ns60d82vm9y7vnmqyql317kq8yr-python3.14-caldav-3.7.0 \
  /nix/store/gl3yzkl48dh7wngr524ildq6lflfnhk5-python3.13-caldav-3.7.0-dist \
  /nix/store/7bvifldxdzkimlxz1j5app89rp2nnag9-mcp-clickhouse-0.6.0 \
  /nix/store/lcpqsn30mpq4374k2zya626d67asay2f-python3.13-aiofile-3.12.3-dist \
  /nix/store/gcwdzs9k39h99kpw16mfvjpgw4dv4iyq-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/vqgh0h9xnqr3i16c45cvvgkvjibkas92-errands-46.2.10 \
  /nix/store/452bjrfxw3m8a0j50hz2sdcxwbjz7mwm-python3.13-pydocket-0.28.0-dist \
  /nix/store/marv55gvf35a9myckai4pz8zyambpfpp-mcp-clickhouse-0.6.0-dist \
  /nix/store/vrvc09j7azq97n51mfl1vy85d0baa6xk-python3.14-caldav-3.7.0-dist \
  /nix/store/qb3byhlxvs75yf8j6ym5x6ba895h35nq-python3.14-aiomisc-18.0.40-dist \
  /nix/store/naii6vpcnwwqgkl1175zgj0wviqp6wzd-python3.13-prefect-3.9.2-dist \
  /nix/store/ip5bamwrada7bd5xw13j5sjgmk31jc15-python3.14-velbus-aio-2026.11.0 \
  /nix/store/hfi3lwwfjgj8hqlfgjidw38bi6vvkly2-python3.14-prefect-3.9.2 \
  /nix/store/va3ydrzx08p06h5nmcfqri4nk6brghap-python3.14-niquests-3.21.3-dist \
  /nix/store/6wil0sik6avjr2lwlg4ssjw8079l5pkz-python3.13-urllib3-future-2.25.906 \
  /nix/store/kad8vrpbd17hyhjgdymvc53kv0pgw9iz-pdf-mcp-1.21.0-dist \
  /nix/store/aybqfhpq99kp7l0hab4qf53dn8cfpvy0-python3.14-prefect-3.9.2 \
  /nix/store/zaklfw83p6d8xpb2rcjw0j3481s75n9a-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/xaqyp71z8x943awqyzbi52p7k4567k2q-python3.13-ha-mcp-9.1.0 \
  /nix/store/4d6laqm0hr27w569nnrq8adxisblqb66-mcp-nixos-3.0.2-dist \
  /nix/store/21h3wqja6qa3yl95kz54rdbl3c251nqa-python3.13-caio-0.12.10-dist \
  /nix/store/xslpr5fs4nr9zwksm8md27lpvcvc3y56-gtg-0.6.1 \
  /nix/store/d6m76r82n03sd0zdwj8avnj14p5qb5r9-python3.14-urllib3-future-2.25.906-dist \
  /nix/store/7zr65k4bpr1z5xzdj0nhmd2n4wc6bmcl-python3.14-ha-mcp-9.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c787x4x5wnahqi1wmi6k5r418g5qhf1g-python3.13-aiomisc-18.0.40 \
  /nix/store/hb9g8mp037zg2k6hj9ibac758rbv1f6c-hindsight-api-slim-1.2.1 \
  /nix/store/xhnjqpx9h4w7fh6606lrx768s27wxdr5-python3.14-aiomisc-pytest-2.0.0-dist \
  /nix/store/42h8a64114iyvhc7924vns5lpmn0y1qx-hindsight-api-slim-1.2.1-dist \
  /nix/store/i1wnmjb5lqg35yjcg9g82f3snjrijbza-python3.14-py-key-value-aio-0.4.5-dist \
  /nix/store/6ljdxlzxm9hsh1m9b7prxyj1n2xvbs1a-python3.13-pydocket-0.28.0 \
  /nix/store/rs0j0ncisfnl0wcw5w5ak84m8z64aisf-python3.14-aiofile-3.12.3 \
  /nix/store/ha22mg7l7vzp4ix12rhjvglym4pgi8pp-oterm-0.26.0-dist \
  /nix/store/0cx7y9j43kmza5y3x7mzdhmfyfvpc8n4-python3.13-caio-0.12.10-dist \
  /nix/store/5994x2jiv2cpl82aqnxylzc884f0y57l-oterm-0.26.0 \
  /nix/store/p03ls8fahn8brkj1b7r368v1hkj8160j-powerview-2026.2.1-dist \
  /nix/store/fqf61ipq44x083p7zf1anl6bfd712ghx-python3.13-aiofile-3.12.3-dist \
  /nix/store/7im4ma1vg87s7jj627bgmabycgfwazjj-python3.14-velbus-aio-2026.11.0 \
  /nix/store/z6h2ygfgk85nnj143hbijah12q19brmf-python3.14-caio-0.12.10-dist \
  /nix/store/f9mssw6bf12z4hw2mrrcqi7qcw1ihysb-python3.14-aiomisc-18.0.40 \
  /nix/store/z9wz88myw0aw4xcqiwd5kx1j7q0054qz-mcp-nixos-3.0.2-dist \
  /nix/store/3zp3s2k8pwlmxb5y4maaib665qgzgbhf-python3.13-prefect-3.9.2-dist \
  /nix/store/ai5ij4w12n6a6wvirpbj7hqdqv9bgq0c-pdf-mcp-1.21.0-dist \
  /nix/store/abs4ffmb6xrwb8q7ckkkviwhx8ib8i2g-python3.13-aiomisc-18.0.40-dist \
  /nix/store/jqljv8kppgwgw12qimzj708q3ga5rf1w-python3.13-py-key-value-aio-0.4.5-dist \
  /nix/store/f07haa37msn9nbfky75fvw82xg4rfc7q-python3.13-aiofile-3.12.3 \
  /nix/store/0133mbxl84ib6299i63cfmwjshxj4klr-python3.13-caio-0.12.10 \
  /nix/store/1az6qfhcmnwjdhk2pyyw2fxgdqwqd2yv-python3.14-prefect-3.9.2-dist \
  /nix/store/qipg944hrhqhvlnx6vlnqqzx1m1aq00k-python3.14-velbus-aio-2026.11.0-dist \
  /nix/store/m0rgal2sb70mhs8gfsh2hd7cx8klvbb9-python3.14-aiofile-3.12.3-dist \
  /nix/store/3rq8f1zfbkh5ij9pxdm7lfjhasmp78xh-python3.14-pydocket-0.28.0 \
  /nix/store/jp8vsq5kj7hk7iib5y0gfkxx5ln20xxl-python3.14-aiomisc-pytest-2.0.0 \
  /nix/store/lk80cr953f27g9rgdn5fmiha69192qrx-python3.14-prefect-3.9.2-dist \
  /nix/store/gfak49bag89c2g2b10n7q1r7gl7835cl-python3.13-aiomisc-pytest-2.0.0 \
  /nix/store/hwalmb2ck2gqjy376ddf9a3d6i1h918s-python3.14-py-key-value-aio-0.4.5 \
  /nix/store/qjfayq7s54z7fgib5alxfgns56vvsba5-mcp-nixos-3.0.2 \
  /nix/store/5d2g2fj6dfsi0pqfxg998c7zvwcg247n-python3.14-prefect-3.9.2 \
  /nix/store/66vfds4a315qcic5wvcr91c2aczimn66-python3.14-aiomisc-18.0.40-dist \
  /nix/store/zqwavs9a8mm32z4jp8q3vb36b3faia7k-mcp-clickhouse-0.6.0-dist \
  /nix/store/zal8yqky92xn73psx70bpb26yy03i6ys-python3.14-prefect-3.9.2 \
  /nix/store/mmcib967qwp4vp2qp192djh0szmxc00a-python3.13-aiomisc-pytest-2.0.0-dist \
  /nix/store/lxbg5ggn30pn82a2s51kc2a351nc4nn1-python3.13-velbus-aio-2026.11.0-dist \
  /nix/store/f5dpax0ymx6wcvw1igcv80r86yvwgw7b-python3.13-py-key-value-aio-0.4.5 \
  /nix/store/k21nf3c007h5cbk7a9rbr2saidj8al2c-python3.14-caio-0.12.10 \
  /nix/store/x4sr008c95aavbv9wfx08aplx1gx8fwh-powerview-2026.2.1 \
  /nix/store/xl2my1f5i9lhzhpks530038qvi982mng-python3.14-pydocket-0.28.0-dist \
  /nix/store/95lh0ssz793z8qbk7rjhwlw5apk2x3wv-python3.13-prefect-3.9.2 \
  /nix/store/4036s7kdmghv44pqda8xk191g1kgvnap-pdf-mcp-1.21.0 \
  /nix/store/72xvs0awhwnwrmsm1b96a15p1f8lfn25-mcp-clickhouse-0.6.0 \
  /nix/store/w22s5rl0gi8mq95mph6c0ddlaij994pm-python3.13-pydocket-0.28.0-dist \
  /nix/store/1wd6ib7p53nwpr48307vb1j0348p2csa-python3.13-velbus-aio-2026.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 41 packages built:

- calendar-cli
- clockenstein
- gtg
- errands
- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- mcp-clickhouse
- mcp-nixos
- open-web-calendar
- oterm
- pdf-mcp
- music-assistant
- prefect
- hindsight-api-slim
- powerview
- python313Packages.aiofile
- python313Packages.caio
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.niquests
- python313Packages.ha-mcp
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.urllib3-future
- python313Packages.caldav
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.caio
- python314Packages.caldav
- python314Packages.ha-mcp
- python314Packages.niquests
- python314Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.urllib3-future
- python314Packages.velbus-aio
- python313Packages.velbus-aio
- python313Packages.prefect
- tests.home-assistant-components.caldav
- tests.home-assistant-components.velbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 40 packages built:

- calendar-cli
- clockenstein
- errands
- gtg
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- mcp-clickhouse
- mcp-nixos
- open-web-calendar
- hindsight-api-slim
- oterm
- pdf-mcp
- powerview
- prefect
- python313Packages.aiomisc
- python313Packages.caio
- python313Packages.aiomisc-pytest
- python313Packages.aiofile
- python313Packages.ha-mcp
- python313Packages.niquests
- python313Packages.py-key-value-aio
- python313Packages.caldav
- python313Packages.urllib3-future
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.caio
- python314Packages.caldav
- python313Packages.pydocket
- python314Packages.niquests
- python313Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.ha-mcp
- python314Packages.urllib3-future
- python314Packages.velbus-aio
- python314Packages.prefect
- tests.home-assistant-components.caldav
- tests.home-assistant-components.velbus

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp

  :white_check_mark: 23 packages built:

- hindsight-api-slim
- mcp-clickhouse
- mcp-nixos
- oterm
- pdf-mcp
- powerview
- prefect
- python313Packages.aiofile
- python313Packages.aiomisc
- python313Packages.aiomisc-pytest
- python313Packages.caio
- python313Packages.prefect
- python313Packages.py-key-value-aio
- python313Packages.pydocket
- python313Packages.velbus-aio
- python314Packages.aiofile
- python314Packages.aiomisc
- python314Packages.aiomisc-pytest
- python314Packages.caio
- python314Packages.prefect
- python314Packages.py-key-value-aio
- python314Packages.pydocket
- python314Packages.velbus-aio
