From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyogrio: 0.12.1 -> 0.13.0
Date: Wed, 08 Jul 2026 14:43:57 +0000
Message-ID: <536793.c4916001274@nixpkgs.nixlore.dev>
In-Reply-To: <536793@nixpkgs.nixlore.dev>
References: <536793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536793#issuecomment-4916001274
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 536793`
Commit: [`7499bc8861a8ac347005a80dd4e5b7e5877c0993`](https://github.com/NixOS/nixpkgs/commit/7499bc8861a8ac347005a80dd4e5b7e5877c0993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7499bc8861a8ac347005a80dd4e5b7e5877c0993..pull/536793/head))
Merge: [`3f8db5cdb2baefbae760f193835b9a25cb2ea7c6`](https://github.com/NixOS/nixpkgs/commit/3f8db5cdb2baefbae760f193835b9a25cb2ea7c6)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/28928194792/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/9nm2gcr1bbij4ss1y0205ms9m62mp8i6-python3.14-pandera-0.30.1 \
  /nix/store/623mbfcvmgjk1pypsailvc217gg0wawp-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/659h1aqhjqs0b2z3d6j26s6cbb0f69wd-python3.14-plotnine-0.15.7-dist \
  /nix/store/k7xqmv0h0s13j2yhvdk0ashkjwigmc3a-python3.14-bsuite-0.3.5-dist \
  /nix/store/llxg7407dlngxm6kd4x58glmclxirhjv-python3.13-inequality-1.1.2 \
  /nix/store/6lgi5g0jz40yjl8dkmbvasfalx68yklm-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/syrh0dkvp2k0klw3vprqxy3b71n1a66a-python3.13-geodatasets-2026.5.1 \
  /nix/store/x3pjas7lr1gaigisswa1ck1c3agywcm4-python3.13-momepy-0.11.0 \
  /nix/store/f4fm14979m1ngwx2vlfq900af6avjc93-python3.13-pyogrio-0.13.0-dist \
  /nix/store/9wanbzb62fl9ncf9an7gghc4lcq6ambw-python3.14-mapclassify-2.10.0 \
  /nix/store/hydk47l0dfyh23mad1kwchq04h4gvhjm-python3.14-streamlit-folium-0.27.2 \
  /nix/store/l28458ba14074kn8ppbyr3i75crkf433-python3.14-momepy-0.11.0-dist \
  /nix/store/rkj1yvq13h66w4wcm203d4lxjqfj2b5s-python3.14-odc-stac-0.5.2 \
  /nix/store/pxn3vm98my04c1lj3bmb7jw75lrs49aw-python3.14-msticpy-3.0.0 \
  /nix/store/qcak4ihj3p0a3c8k0jgl9py6j9wqrb4x-python3.14-folium-0.20.0 \
  /nix/store/a3p6kv0i5nsgclj5kvx1srqlq9y4hm21-python3.13-osmnx-2.1.0 \
  /nix/store/k6636iivaj8hyf0aharqbh07z467r5ll-python3.13-wktutils-2.0.0-dist \
  /nix/store/5787ks3siamgl3fmzanrv04avpg6d1jn-python3.13-wktutils-2.0.0 \
  /nix/store/s75iz1ddckmbzsllrcw1i1shg1fny2dq-python3.14-streamlit-folium-0.27.2-dist \
  /nix/store/31v56biz5acqv5ibn7l3kq7d8l012arx-python3.13-overturemaps-1.0.1 \
  /nix/store/3fchabyplxc3xrpsrn5i0va4a3qx2y2j-python3.14-geoarrow-pyarrow-0.3.0 \
  /nix/store/d1yyn3bpinwk5pg7h2a5zffx44pq7bx3-python3.13-geopandas-1.1.3 \
  /nix/store/afj3w5d3pnk5pcilvnzhnnzgxbp1p260-python3.14-lida-0.0.14 \
  /nix/store/fbrfpfci1qg3h562iw72arjcndji0x23-python3.13-overturemaps-1.0.1-dist \
  /nix/store/13nq08rvdga5pgsasakxh5696zfxi2pn-python3.14-msticpy-3.0.0-dist \
  /nix/store/813gy13917glgfwn9l23fvj9alxc5yj9-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/0p85ys7jxmvyyi59lvkvdg55mxw5ysyb-python3.14-plotnine-0.15.7 \
  /nix/store/ph8pa28512zdprvcbrsgs0q6mnhvvjmp-python3.13-libpysal-4.14.1 \
  /nix/store/73wpsq4rzpai09vwd1a06adfv40h1ry5-python3.13-folium-0.20.0 \
  /nix/store/29ynpd4md2xy2jblvhfzljrwfpan5y8p-python3.13-osmnx-2.1.0-dist \
  /nix/store/q3vf2xl687c6yypjddhp63y23w248wjq-python3.13-mapclassify-2.10.0-dist \
  /nix/store/a829g1gysiiwglapxyzxgsbahcd06cw3-python3.14-osmnx-2.1.0-dist \
  /nix/store/lplz1m54rap88yc1i4nhxx5kgg72mifn-python3.13-bsuite-0.3.5 \
  /nix/store/6h6ggcjf4xa1qszwksgy1d0mmgkk6nam-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/px5fq8iwcg9f2s3cdi8scldpm93fxaqj-python3.14-geopandas-1.1.3-dist \
  /nix/store/hl72hdsbvrkbsqblmcl8psgqpgi62wm0-python3.14-odc-loader-0.6.4-dist \
  /nix/store/qaf78ncbmfn6pyjky42jly1nlvllqwdp-python3.13-shimmy-2.0.1-dist \
  /nix/store/89yfy26f4rjij36avfijydyi6l1w8r9w-python3.13-vmas-1.5.2 \
  /nix/store/36srvnzamsnxlx4s2dfng61p12jc6rny-python3.13-folium-0.20.0-dist \
  /nix/store/q2l99vbsyj5wqng0fzz3cmf1ghpkpx56-python3.13-msticpy-3.0.0-dist \
  /nix/store/j6skskyxdkb45fkcjjs2ykf6m753x98z-python3.13-geopandas-1.1.3-dist \
  /nix/store/aa1s8w4x3vcwz0a9h9pf9a8m33616962-python3.13-plotnine-0.15.7-dist \
  /nix/store/4s541p8q6msga2wayh1j8ywvgwsy0zg4-python3.13-odc-geo-0.5.2-dist \
  /nix/store/cqmwx22vaggvvif8y8pyvxwmzgil06m4-python3.13-geoarrow-pyarrow-0.3.0 \
  /nix/store/bhv67r73xzscij09hanv3gngi8n80sz3-python3.14-geodatasets-2026.5.1 \
  /nix/store/x9mv6xhsf7rzyrncp8z4pn20rh4zb4na-python3.13-plotnine-0.15.7 \
  /nix/store/khvdzakd0hgcd4mrb499jxnjr8gsm5qx-python3.13-geoparquet-0.7.5 \
  /nix/store/rz5a0bbsza5bbvkfmlbc69ihn6ns7fn6-python3.14-pandera-0.30.1-dist \
  /nix/store/mdc7cbhll9a822nc89wd82q6ip2gf3sx-python3.13-mapclassify-2.10.0 \
  /nix/store/6yxcwl5w8jcf1l7v8d2z4vcb1apwlhkk-python3.13-pyogrio-0.13.0 \
  /nix/store/rfq39b4nzh43izdxmvy5r9vp525dvkra-python3.13-pandera-0.30.1 \
  /nix/store/pcly0q35knhfhlpnsdw8c5qk9zr5q5pb-python3.14-libpysal-4.14.1 \
  /nix/store/k2k953swi26vv3q8dm6lpxzk9kvxr2xv-python3.13-odc-loader-0.6.4-dist \
  /nix/store/syws26i16w5dn1hjlrqsf8ikfyqga4zw-python3.13-bsuite-0.3.5-dist \
  /nix/store/jxq5rq90s7av4vhjdsxhy7jlr0i9rrh1-python3.14-libpysal-4.14.1-dist \
  /nix/store/zbilal8v6hivfh1n2h7z8gypbk8ssa2g-python3.13-odc-stac-0.5.2-dist \
  /nix/store/989spxvk8yks69v03lzjcndj2pddwfww-python3.14-lida-0.0.14-dist \
  /nix/store/v3xxj1lr736wyv9y0izqndwklhfljh1f-python3.14-inequality-1.1.2-dist \
  /nix/store/xlxv7n044gsdmsb27samzsnz75wr06r1-python3.14-odc-geo-0.5.2 \
  /nix/store/rnh34ni6b0xv14gwgvlzrij2s3gs86z5-python3.13-streamlit-folium-0.27.2 \
  /nix/store/113icmk9m7rfl273qygggj1i9mw2br1f-python3.13-odc-stac-0.5.2 \
  /nix/store/lkks5jnwcghrnci1b6qpzxg60zhs8h5n-python3.14-folium-0.20.0-dist \
  /nix/store/33wq8msvpjkn7xghbl39pydy7gpqrvl4-python3.14-pyogrio-0.13.0-dist \
  /nix/store/cyl6rnnrwm5j9mr16iqdyrm3rhllwy7a-python3.14-geopandas-1.1.3 \
  /nix/store/whv2g0x53bv76398gz8p70jdwcxzhr9h-pyspread-2.4.5-dist \
  /nix/store/smi9nj2n80xp3r02d2fvlqyw74a6x239-python3.14-pyogrio-0.13.0 \
  /nix/store/rss06byh2i5p03li6z64apqimzqyb6qh-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/p2ndmmjw634kii149d7yrnm59vhn4prb-python3.13-streamlit-folium-0.27.2-dist \
  /nix/store/7fxhqxbjbr41z8iwh69y8hjqrlxzzgz3-python3.14-odc-stac-0.5.2-dist \
  /nix/store/0jzikkzasnkvlymhy930g84cijx0nl4s-python3.13-vmas-1.5.2-dist \
  /nix/store/l8bifjkfahh3j41pa4qaxaaxwc2n1sbv-python3.13-momepy-0.11.0-dist \
  /nix/store/hg9pq6zb90j9ad4gwv21zynsvv2wpzvx-python3.13-odc-loader-0.6.4 \
  /nix/store/pd0v5x9ckavprcdznb65dljn47i19mnj-supercell-wx-0.5.3 \
  /nix/store/a1pkh2ffwqzljjxvmsaygz5pnvv0m4l8-python3.13-pandera-0.30.1-dist \
  /nix/store/z6dqdxmv92hw3aq0r18zijfc38f690yg-python3.14-wktutils-2.0.0 \
  /nix/store/cffm7jfzg3p0inr92rrx831zp6hr7822-python3.13-libpysal-4.14.1-dist \
  /nix/store/qdix1l4w12a24rrcdpjavfysqzln9s9h-python3.14-geoparquet-0.7.5 \
  /nix/store/41b21gb45c9ikw6x26s0awj2h32jsp2f-python3.13-shimmy-2.0.1 \
  /nix/store/2iqbn9xm2d90ka3g2149fmb6dswdywvq-pyspread-2.4.5 \
  /nix/store/7al4y8blmv09dxshbmsqcanc6p37m812-python3.14-odc-loader-0.6.4 \
  /nix/store/ghh7p41mzrll26brqs6vn9mkwkskifvy-python3.14-momepy-0.11.0 \
  /nix/store/4p3lq0jsmyparqqk5051ys6k5njy5cqn-python3.13-msticpy-3.0.0 \
  /nix/store/lp7ia9mjjpwzc5simib1dkcqf5amhnzv-python3.13-inequality-1.1.2-dist \
  /nix/store/8ds38mai4sksfgvqy02va8f4s81p3by7-python3.13-lida-0.0.14 \
  /nix/store/ny7b2cxpjcxcwfi0b9lyd0dzdqv0p4pv-python3.14-geoparquet-0.7.5-dist \
  /nix/store/dm78lnkjjx7c97jkjyqsacwb559lqsy1-python3.14-bsuite-0.3.5 \
  /nix/store/f72j43ykjwbdzy6r8mkc2xvdsv40g5h1-python3.13-lida-0.0.14-dist \
  /nix/store/kaiyf49iwq789b10p7jyl39h7gcxcw6g-python3.14-mapclassify-2.10.0-dist \
  /nix/store/qqlnfljk96f0z97filj1w8cp1x0jq1yb-python3.13-geoparquet-0.7.5-dist \
  /nix/store/fnbfj8jycf5dwkdwmjx0nlwmybp1ivss-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/zg4lad9nchn6jxb0ykqis7g86v4aasaa-python3.13-odc-geo-0.5.2 \
  /nix/store/2m2c49hhmvvlalzk9hf22m1a23147adn-python3.14-inequality-1.1.2 \
  /nix/store/hs1iqcrni2fj92cwh8zk5s27y0d3c761-python3.14-odc-geo-0.5.2-dist \
  /nix/store/pygz60nhza8azkn1iar00jbbcfbs1ds6-python3.14-osmnx-2.1.0 \
  /nix/store/svn0z1n3ac0140pmslqj3rk762z36fqi-python3.14-wktutils-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/007xjvy4zrfm74sinqzvm4as3ix97rih-supercell-wx-0.5.3 \
  /nix/store/d1dwsc73nx5h41b8r3gw7kzhw229ar2l-python3.13-odc-loader-0.6.4-dist \
  /nix/store/76flgyb4ab0p3fcnrmm3din72pkdflmh-python3.13-odc-stac-0.5.2-dist \
  /nix/store/g9i3ppk0maii42yr6cnqmcxwfrj75b8a-python3.13-msticpy-3.0.0 \
  /nix/store/4lzjdfd0xylabjk1jac9pbaz9wcsmdca-python3.13-osmnx-2.1.0-dist \
  /nix/store/yq12yifmxdg2y9qzvpl8x25fdlpjzv9n-python3.14-bsuite-0.3.5-dist \
  /nix/store/b1haqi8ka9571wznssxdp3ghjqm45zmx-python3.14-lida-0.0.14 \
  /nix/store/k9phk8490fkznb6b9kqx232q68x1yfyw-python3.14-odc-geo-0.5.2 \
  /nix/store/nd63n77m00fjxml7kclbmwf3hz20npg6-python3.13-lida-0.0.14 \
  /nix/store/4ga1r366lbshzha9mg5kxdagfbv89pvh-python3.14-libpysal-4.14.1-dist \
  /nix/store/y8f2karadjbslx8l028197kdzrfpz3av-python3.14-geopandas-1.1.3-dist \
  /nix/store/vqmw8g1228dsn2mdfig1mc5b07n8ma0w-python3.13-folium-0.20.0-dist \
  /nix/store/j07wq4hm1wq7gs9a7fyyms8drzvrhls4-python3.14-mapclassify-2.10.0 \
  /nix/store/4sar7pkm25rbxk7nkpsdyczwv2612np2-python3.14-wktutils-2.0.0-dist \
  /nix/store/cgiyhyfxhblnw3lks328jh0043vdl85a-python3.13-streamlit-folium-0.27.2 \
  /nix/store/05j0780wjm9s7z9h4a7nwy55mq6p68pv-python3.14-pandera-0.30.1-dist \
  /nix/store/8cb9f93c3qsqyhhi6yyqq91g1isdcii3-python3.13-geoparquet-0.7.5-dist \
  /nix/store/cwm5iw9ycc5k643vapm5znq5ba8pmgg4-python3.13-msticpy-3.0.0-dist \
  /nix/store/clq6gwx9q7ck3lnjxny1sdp028h06pbn-python3.13-inequality-1.1.2 \
  /nix/store/57z1v6dv47sc3v7i7rvxp4c3bnsg2qmh-python3.13-odc-stac-0.5.2 \
  /nix/store/2cwrl51ifs567y41hzc8kpdmp5jil7jd-python3.13-libpysal-4.14.1 \
  /nix/store/2rvz9gzb9lh657dwr0a1y1kbrmqvlw46-pyspread-2.4.5 \
  /nix/store/b9smyfy8dasshgwd1kjkj11d11bngl4k-python3.14-geodatasets-2026.5.1 \
  /nix/store/irp0mzs4kjgy04zzi5n6cxgllyp07mlq-python3.13-shimmy-2.0.1 \
  /nix/store/cmxdhlq7k1h3j6nd28hzywf7iwc16zqy-python3.14-inequality-1.1.2-dist \
  /nix/store/iv8dzsy4szmfrl62c7z98a81hx337wpd-python3.13-vmas-1.5.2 \
  /nix/store/r4025mc96qnmn79lfac94w4anqhv9f4b-python3.14-lida-0.0.14-dist \
  /nix/store/63vak798250sfszygf35qrdhx4plhp1w-python3.14-folium-0.20.0-dist \
  /nix/store/n215kf6vz1nz71hrv38lkhwmbkm1cymn-python3.13-plotnine-0.15.7-dist \
  /nix/store/g8rxx57k5agyyv9xplfaq9g1bxwxwgjf-python3.13-geopandas-1.1.3-dist \
  /nix/store/shig5f800h64rk97x88fc7d0pgyzws8i-python3.14-odc-stac-0.5.2 \
  /nix/store/3qwyg1izn213yi8dvlirrg82jw35mpfd-python3.14-osmnx-2.1.0-dist \
  /nix/store/akgv24vqma7w4dj8rwngbmv1a2s75vjc-python3.13-geoparquet-0.7.5 \
  /nix/store/q8bqjy2bk6albl7c8hgjb99dsgfj0144-python3.13-folium-0.20.0 \
  /nix/store/4fwkb61ad8j9nxwdjvgbdmpha795lp94-python3.14-pyogrio-0.13.0-dist \
  /nix/store/vqyc0cw402wqwv39f0qqrkh6sqahch6p-python3.14-osmnx-2.1.0 \
  /nix/store/qjwwjiz3qqh2jb39bmz18bgbdaxcmj2n-python3.14-folium-0.20.0 \
  /nix/store/myimb7x7kv6jga8i8g87l2d3lamywa2z-python3.13-overturemaps-1.0.1-dist \
  /nix/store/hgynvdaqk3yd9mnns3fw1zwrv40q21sy-python3.14-streamlit-folium-0.27.2-dist \
  /nix/store/fagrxhy3jspbpswy1ldxkxyw0x8p723w-python3.14-momepy-0.11.0-dist \
  /nix/store/yc4s85vbgxaqmch0szzc8qb4zd44cjdw-python3.14-streamlit-folium-0.27.2 \
  /nix/store/xq1isidyk6c40lg91rir51yjsy6gza6p-python3.13-pandera-0.30.1 \
  /nix/store/xycjnrqqkbrzys3az54m6s7jv5202gdk-python3.14-plotnine-0.15.7-dist \
  /nix/store/75291zs8cwa9wchki0f0dyspn456d3av-python3.14-plotnine-0.15.7 \
  /nix/store/fcb6b7i5rsrbpp8his8llyysp2wqpi6y-python3.13-mapclassify-2.10.0-dist \
  /nix/store/zhgq3adkyd8qw5dnihp3fbl0g4d9bs0d-python3.13-odc-geo-0.5.2-dist \
  /nix/store/5aiyn11xi9a2asp43wrnvz0xbg2wlf1k-python3.13-inequality-1.1.2-dist \
  /nix/store/2w3zdbxaqf2gkc9s9gksw6irnhv3wriy-python3.14-odc-loader-0.6.4-dist \
  /nix/store/fmcfhvaz4dxpv81in0mz5vlbd3v9syin-python3.14-geoparquet-0.7.5-dist \
  /nix/store/2m3rglz4v5vvczni1z6iill714q349qf-python3.14-wktutils-2.0.0 \
  /nix/store/a3ngpppqm8zqhmny09rymxjy6rz7ch81-python3.13-wktutils-2.0.0 \
  /nix/store/bxkn9rrzlj6q9wpzahq34lvschc930h5-python3.13-overturemaps-1.0.1 \
  /nix/store/1ddpmx499yd1wlhcqzbdm3d3sx4yck1g-python3.13-lida-0.0.14-dist \
  /nix/store/23iza5n4kd715s1mgggvnb2ms05nzyjc-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/v8cimih74wgmw61nk5awzngn584dz3sj-python3.13-bsuite-0.3.5 \
  /nix/store/npqq6bggwvbwxk7zw6mqkx25b58hspvv-python3.14-geoarrow-pyarrow-0.3.0 \
  /nix/store/xjk28rzahz1xafx13q43i2d64ich4z4d-python3.13-geopandas-1.1.3 \
  /nix/store/3xn3pvscgxb3khp4k1mz8h6qwz5jaig9-python3.13-momepy-0.11.0 \
  /nix/store/6v0c71f6ps08kcghs9vg4sjbvr33n04p-python3.13-vmas-1.5.2-dist \
  /nix/store/41c2rny848p0imsyikjs8ifp54ss802s-python3.13-mapclassify-2.10.0 \
  /nix/store/jm6qbbzi9rqyjzlqjcn95npp7mp7f99p-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/8vl0f680qi1np2qym4wwim3c7jfkm1nw-python3.13-osmnx-2.1.0 \
  /nix/store/jss7bn708d8dbgdkwqawl5bqwd4mk8a4-python3.14-bsuite-0.3.5 \
  /nix/store/40bxi39yzpcyi6cshahbp4q4yl2cyqr6-python3.13-wktutils-2.0.0-dist \
  /nix/store/1jvp7sb3fxv7wd4wgrqb39aps1b54vrl-python3.14-odc-loader-0.6.4 \
  /nix/store/db32z8hsg8caj6ya34l67c5gwkscjvih-python3.14-geoparquet-0.7.5 \
  /nix/store/aql1k8cbyca8skfzqn2wj217ylhy4kap-python3.13-momepy-0.11.0-dist \
  /nix/store/wr58g2aw55x3rpwhj273ks68mvbh1pi5-python3.13-libpysal-4.14.1-dist \
  /nix/store/bjgkb7l4cql515flrjakzskmxzc6kxf5-python3.13-streamlit-folium-0.27.2-dist \
  /nix/store/82cx0dp67zc49c79in363dib1dmzf18f-python3.14-odc-stac-0.5.2-dist \
  /nix/store/3802bf7b056mq4i6c9anlrjzlpb52q77-python3.14-odc-geo-0.5.2-dist \
  /nix/store/4grigjskygg9vj2ribn88vig6sr25438-python3.14-inequality-1.1.2 \
  /nix/store/081n7h294izpyyr7ci2jpqrhij37mydb-python3.14-libpysal-4.14.1 \
  /nix/store/gmlvp17i79ycfgksjwy0n6syh4sbpv3j-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/slkwn89347f0bkh259vl8cqf9b73c6mb-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/s8diqbqjib0v0cf58anw1q5b575km1wj-python3.14-msticpy-3.0.0-dist \
  /nix/store/yvibv6vazh3d7qird43xk18rks1xrv4s-python3.13-shimmy-2.0.1-dist \
  /nix/store/ipws5bgyajwzjcds86n9l1j6icl52cgf-python3.14-mapclassify-2.10.0-dist \
  /nix/store/yjid5x7pg2v9rs0ms1almnxibl5g8274-python3.13-geoarrow-pyarrow-0.3.0 \
  /nix/store/h5lqwsdrz1zj28y7sq3y0426brv2dncm-pyspread-2.4.5-dist \
  /nix/store/xiz036migbfwdghinid76a6fzra834zs-python3.13-bsuite-0.3.5-dist \
  /nix/store/nlnharx0qw8g0yaqpcwz5yycz4fmvd3k-python3.13-odc-geo-0.5.2 \
  /nix/store/2g7qc8jrsjcwk66bms503hgqh06v3rn7-python3.13-pyogrio-0.13.0 \
  /nix/store/vg3pckl2csxcschc1k3glrwr4fmy3302-python3.13-pyogrio-0.13.0-dist \
  /nix/store/52fa8g61g6fwv70l50gny79mmbpdp7g9-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/8n1wza33l4sg4hakbvw678v8d1wjqx71-python3.14-pandera-0.30.1 \
  /nix/store/1ivrw110agj1rzplxby8nfmqclf8q7sv-python3.14-geopandas-1.1.3 \
  /nix/store/slqhj6s2fwjgx3x808z1nrrxyd9ag2a3-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/n8ziwiiprv1ir570p2jawh624s499p3n-python3.14-momepy-0.11.0 \
  /nix/store/b89nhj581y9kjq3xmwvn6d86pnazlkiv-python3.13-geodatasets-2026.5.1 \
  /nix/store/ldwmvv9anslxmffynpgsaxq79ll9m93r-python3.14-pyogrio-0.13.0 \
  /nix/store/111ybf9hhhsb85g84cf72wci0yz3wj67-python3.13-plotnine-0.15.7 \
  /nix/store/iv38z8grzn3rn3fia17pzngdxdn3rasq-python3.13-pandera-0.30.1-dist \
  /nix/store/2xal7rsi8i9pfflfgllpmrld2j0gav9b-python3.14-msticpy-3.0.0 \
  /nix/store/jaa6silkfvp70lmcwhm847flwy5nqlny-python3.13-odc-loader-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/7l6a4vl2hcycpraxf76gahgmgkyi3248-python3.14-geodatasets-2026.5.1-dist \
  /nix/store/2wc3jps42riqlp7j388xfal26ld2r2iq-python3.14-msticpy-3.0.0 \
  /nix/store/9bc2lzv3qxb29ra2ckynq1iv0axbmlf2-python3.14-libpysal-4.14.1-dist \
  /nix/store/1p1gwnax7899dnmgx117qdy6x5hbpk6m-python3.13-folium-0.20.0-dist \
  /nix/store/dh80z6jp015g7wcvq887vlqb1ssqlp6a-python3.13-geopandas-1.1.3 \
  /nix/store/8yw62v4p7nvcijvyjsyrym24pa2cbs82-python3.13-libpysal-4.14.1 \
  /nix/store/xz18jhyymkz8n6wmcpmv8f9qjbsbx5h9-python3.13-libpysal-4.14.1-dist \
  /nix/store/1ghsrykcs615r88cs7kjscj6113lr20z-python3.14-bsuite-0.3.5-dist \
  /nix/store/8x2fc0jlsdrh4kihh4dqq6iagiwmblwp-cai-1.1.5-unstable-2026-06-05-dist \
  /nix/store/rb5j04j0msjdgr9n24m9071gbxxdinpg-python3.14-folium-0.20.0 \
  /nix/store/x0ifdak5sbvqppgkydy3yvj4i8nf6zrc-python3.13-geoparquet-0.7.5-dist \
  /nix/store/b6z9x7shb84vp2wj4vm0zngzpc0xf50n-python3.13-streamlit-folium-0.27.2 \
  /nix/store/hb4slrhmsfx0b47plyzaxg91rgg0s9xv-python3.13-streamlit-folium-0.27.2-dist \
  /nix/store/r0p9xv61maixzj6p46az9gdl6jphbbhs-python3.14-mapclassify-2.10.0-dist \
  /nix/store/9m4q9jzacx51nxx0xwr4pmpmms4lmnyv-python3.14-plotnine-0.15.7 \
  /nix/store/ais7s6addbnp33mihn4dsygw9p6fbh9i-python3.13-overturemaps-1.0.1 \
  /nix/store/bfn0d8vzsbcdqkx667cqml14qnjpidpf-python3.13-msticpy-3.0.0-dist \
  /nix/store/zqk57zpc56f10z2gchfjr6vknwplqs93-python3.13-geoparquet-0.7.5 \
  /nix/store/5gbqk79kp9dpdd9xa8aaii1g1knhmv8p-python3.13-odc-geo-0.5.2 \
  /nix/store/yfpz7r3s6ss35i5wsg6csm0m2ybakmkb-python3.14-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/fpvv2yb30v4p23hy750hznz8wfsmfxib-python3.14-odc-geo-0.5.2-dist \
  /nix/store/rdq12j9lkkarmnbl849npy52gw5055qj-python3.13-wktutils-2.0.0 \
  /nix/store/a7ql0pivixfsg02g7v2d0nmnf1r0yxjr-python3.14-osmnx-2.1.0 \
  /nix/store/6i2n1hksxpdvlyfx598i5cyhdb00avhs-python3.13-inequality-1.1.2-dist \
  /nix/store/5h1sgni5bxbkzgvgb4v31klxl3sagcs6-python3.13-folium-0.20.0 \
  /nix/store/4d0d750mghx1swm6dgf0cmi88cidmiih-python3.13-mapclassify-2.10.0 \
  /nix/store/gwk5sslbkrj2cajd0fjdz4kzpq8asa7k-python3.13-pyogrio-0.13.0-dist \
  /nix/store/hhrr7p80b4qb0b94k69k8mgb8wvz9a31-python3.13-msticpy-3.0.0 \
  /nix/store/srrip7dk19c62cli5cywcs2ynswpnbb8-python3.14-mapclassify-2.10.0 \
  /nix/store/8w85pdwshwfvvghgjlfgz0573xnzkn8i-python3.14-streamlit-folium-0.27.2 \
  /nix/store/j0hj877bf8pxjp3y2h09r1mhsg7vzqhk-python3.13-mapclassify-2.10.0-dist \
  /nix/store/dn4h61qwr5qvgyscrzmpq04nfs0mhasd-python3.13-wktutils-2.0.0-dist \
  /nix/store/l2xaqnp13hdk6ngrngf00ysxq2c7zlz0-python3.13-inequality-1.1.2 \
  /nix/store/358qkzq3i15l7vx1rc2z2gg6kg7s6mng-python3.14-streamlit-folium-0.27.2-dist \
  /nix/store/s405dhswczd55dhljjc38gafdzhvwbr0-python3.14-wktutils-2.0.0-dist \
  /nix/store/iqm0i1ndy7kz3rf0mm6c62wc35v0wz19-python3.14-odc-loader-0.6.4 \
  /nix/store/p0xnkjgbkv7wghwxisbhzd9sv88w1ccz-python3.13-geodatasets-2026.5.1-dist \
  /nix/store/ypdznk2slapg4vv1xgdyiq4lqrc55lsh-python3.13-bsuite-0.3.5 \
  /nix/store/hggpjhcfy00dr52rlppchcj0hvknwkj4-python3.14-odc-stac-0.5.2 \
  /nix/store/djz5qxwaab0ja3z18r33xgrpanh4ba5l-python3.13-odc-loader-0.6.4-dist \
  /nix/store/21q30xdpaigjqhj0ypsci5w612hbl3yc-python3.14-plotnine-0.15.7-dist \
  /nix/store/642fwck6k0rq78vsl8pk1mrz1jjcnkqp-python3.13-osmnx-2.1.0-dist \
  /nix/store/r5z98im2zghdanwk1hn4dxgmfq7xz5i6-python3.14-odc-geo-0.5.2 \
  /nix/store/y5w5513l1ac86hh4vabsz9hkfaradlz2-python3.13-plotnine-0.15.7-dist \
  /nix/store/ifwyq53vmmx0431fpazzldaywsckg2ji-python3.13-geoarrow-pyarrow-0.3.0-dist \
  /nix/store/s6mk88g6bc1d53nmfacmxs2lnj57jym1-python3.14-pandera-0.30.1-dist \
  /nix/store/iswywbrv7b1s5ci1pr0s1nslad1d3zb5-python3.14-bsuite-0.3.5 \
  /nix/store/gvihvaakkv3m6m4pngnnhnw2yfv621in-python3.13-bsuite-0.3.5-dist \
  /nix/store/mga44g0snw4h7xx777yghxjy12jj28gx-python3.14-folium-0.20.0-dist \
  /nix/store/djcqqh20b2i3wc01s7db5zyqvxv6mixg-python3.14-geopandas-1.1.3 \
  /nix/store/1v95qcfz45qdfijkynimxbi00kw25rzg-python3.13-overturemaps-1.0.1-dist \
  /nix/store/g043diid246628yzsaf5isjx46l4mzbf-python3.13-odc-stac-0.5.2-dist \
  /nix/store/js1zg7s82rxsizcjnwsxcxljn6xl1z2v-python3.14-wktutils-2.0.0 \
  /nix/store/4yr455mwhrnndh1rjc9xr48jwqxxj6ig-python3.14-odc-stac-0.5.2-dist \
  /nix/store/zmz14zp9rhr5mj72plx8hlbrzs2d1idp-python3.14-pyogrio-0.13.0 \
  /nix/store/0nafx3vj9vb6fza2mzwnbjkd655mif2a-python3.14-momepy-0.11.0 \
  /nix/store/3qbvs8jjsl5xp1cqzdscf8q04xffhxhm-cai-1.1.5-unstable-2026-06-05 \
  /nix/store/acy0cvwkf9skpdcf8hdi6kg2w2v2890v-python3.14-geoparquet-0.7.5 \
  /nix/store/w9sz2kpsmngj1q04blqmi0gx48m4iyly-python3.13-geodatasets-2026.5.1 \
  /nix/store/zg6gypf0sfyh5amnca8f26fn72yznbls-python3.13-pandera-0.30.1 \
  /nix/store/asd79b59y6mnni29ss0pr9h4yyfid7q0-python3.13-pandera-0.30.1-dist \
  /nix/store/ysigg2xr96w9a7cx7hiy72n4spp8nn0z-python3.14-odc-loader-0.6.4-dist \
  /nix/store/7k37nwp637jjiv82phnxksxw9jj5wrql-python3.13-geoarrow-pyarrow-0.3.0 \
  /nix/store/6rs07caf3vqi17fxbfbxnwk0liq6dg86-python3.13-momepy-0.11.0 \
  /nix/store/d3kc5167m9frqd4inh1ldasjrclhns3v-python3.13-osmnx-2.1.0 \
  /nix/store/j8x3lfdp0gqkj2fg9i221m4jk6b4riff-python3.14-libpysal-4.14.1 \
  /nix/store/6dk7gdv5wdh35s74k1if6rb2gkibap42-python3.13-momepy-0.11.0-dist \
  /nix/store/knipcgnwccfs0ds71vga1prs5ldngnhm-python3.13-plotnine-0.15.7 \
  /nix/store/pk19iqj5n3ayyy5g55cm4mrjk11alqvk-python3.14-momepy-0.11.0-dist \
  /nix/store/ww84nvw3hfgsq2k7gbpdl4m67rcci7wy-python3.13-pyogrio-0.13.0 \
  /nix/store/4fbwxcay3bdasld95zc6rxbpcdyf5in3-python3.13-geopandas-1.1.3-dist \
  /nix/store/jrbfxgxsl93avazmmvfnjb8nn573ini4-python3.14-osmnx-2.1.0-dist \
  /nix/store/77n1ql3927zdwjwsg1mzmzn563nzrqq7-python3.14-geoparquet-0.7.5-dist \
  /nix/store/sg83bi973mhcf2k8drl53w6gaxzpwpsg-python3.14-geopandas-1.1.3-dist \
  /nix/store/a4qmqpi0ahiy0f24qbcg3wvf5bsnj8aw-python3.14-pandera-0.30.1 \
  /nix/store/bwq21n9pz1gi302v72mcjjchhxkfrs97-python3.13-odc-geo-0.5.2-dist \
  /nix/store/cqyw6i0fvwr6rpp0w8h2fr2a13mcj30m-python3.14-inequality-1.1.2 \
  /nix/store/w1r6nfmlbdmzsa4bpsiq7shmhv6vpz0i-python3.14-geodatasets-2026.5.1 \
  /nix/store/ihbfxmidhjgj38n6g0nk49mdngdbay5q-python3.13-odc-loader-0.6.4 \
  /nix/store/ff570aaxznrypk1a100gmmbzbybgw4bf-python3.14-msticpy-3.0.0-dist \
  /nix/store/kz97mm6i2n6x84mixr2x670v2hjcnwgy-python3.14-inequality-1.1.2-dist \
  /nix/store/2w8ddahnxwnf72z17rl2i7q5ymj5g6ym-python3.14-pyogrio-0.13.0-dist \
  /nix/store/g0c4mh8aq4ra5g1zw60ksjc28l7yn8iv-python3.13-odc-stac-0.5.2 \
  /nix/store/5zmcldzpni2n57kllp4gcha1iwm8s24x-python3.14-geoarrow-pyarrow-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 48 packages built:

- cai
- overturemaps
- pyspread
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyogrio
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `aarch64-linux`

  :white_check_mark: 48 packages built:

- cai
- overturemaps
- pyspread
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyogrio
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 42 packages built:

- cai
- overturemaps
- python313Packages.bsuite
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyogrio
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.bsuite
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils
