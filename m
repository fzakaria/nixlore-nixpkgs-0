From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.13.9 -> 0.13.10
Date: Mon, 30 Nov 2026 08:11:49 +0000
Message-ID: <595318.c7272600445@nixpkgs.nixlore.dev>
In-Reply-To: <595318@nixpkgs.nixlore.dev>
References: <595318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595318#issuecomment-7272600445
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595318`
Commit: [`89a50296d530ddabc297cfdc38350f03dd32ca1e`](https://github.com/NixOS/nixpkgs/commit/89a50296d530ddabc297cfdc38350f03dd32ca1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89a50296d530ddabc297cfdc38350f03dd32ca1e..pull/595318/head))
Merge: [`e08685361dd7bf3f12e696ae3b70b4a802ba443f`](https://github.com/NixOS/nixpkgs/commit/e08685361dd7bf3f12e696ae3b70b4a802ba443f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46354977111/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfxkavr91096qv0lri514njd3nrqhcw2-orca-slicer-2.5.3 \
  /nix/store/z4q8jqqxma66i7r68bwgjf4f4mf4h65n-python3.14-ipycanvas-0.14.3-dist \
  /nix/store/6ysj4aqgg09i4qmc9ir89qgpqnc8dn3v-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/nqc4dn5lbibf52cfy4q2g5cc8c5fgxdb-anki-26.09.4-doc \
  /nix/store/dywirzdh9k6yhy094l7zf5gar77mbmmd-python3.13-kestra-2.0.0-dist \
  /nix/store/m22c8dqc171yhgfmvsvcq9va8110sda9-python3.14-hatch-1.16.5 \
  /nix/store/rj81170vwcr1nv36npw8i7wqvr1agldj-python3.13-ipycanvas-0.14.3 \
  /nix/store/mg59j33sgdj8rz40zpaq0cc74099f4af-python3.14-ipycanvas-0.14.3 \
  /nix/store/bh6zrzlzbzpw2f358sag5n3jvi5byvqy-orca-slicer-2.5.3-debug \
  /nix/store/83q64yk4lcn9f4yx9k1f0pcalxp445xx-python3.14-ipydatagrid-1.4.0 \
  /nix/store/hsqakjk9cyfrskfqkpysalggc5b6yi5k-python3.13-amazon-ion-0.15.0 \
  /nix/store/kyk7wkrk1v41gpv1gxv8yi7m16qsbk90-ki-ng-0.0.20a \
  /nix/store/3057jpl062ym180pn6b9ab33yk52qrr6-python3.14-py-build-cmake-0.5.1-dist \
  /nix/store/lvjqvwnzzvhhprlj5m925yszhfabiimg-python3.13-crewai-cli-1.15.45 \
  /nix/store/sih0yrd9sglh327l78g0fbn1pccw2ris-python3.13-kestra-2.0.0 \
  /nix/store/2lzkn3qvcdf0lhg7n18kkbzjjyyhrf4h-windmill-1.839.0 \
  /nix/store/mvfbs7hgcmwg1yvjvv2qxvsckkzgwwvp-python3.14-hatch-1.16.5-dist \
  /nix/store/mqycggj1k4vjrjqvvbsvr9qqp21ypsis-python3.13-crewai-1.15.45-dist \
  /nix/store/sp3lbry4y642bp5sr77mjsr10gq7kqv7-python3.14-kestra-2.0.0 \
  /nix/store/aq0dj23iacs8g4939ki1fdlgcwczw50d-python3.14-uv-0.13.10-dist \
  /nix/store/ajj66mgy40rmbn291zivzsxgb53jxciw-python3.14-comfyui-manager-4.2.2 \
  /nix/store/bx4rkvpf3g4wcnr9dzk9fkxp9ajw8dv3-uv-0.13.10 \
  /nix/store/dhp1lr615mp2ndchll11jly6vllynbk0-python3.13-amazon-ion-0.15.0-dist \
  /nix/store/csavz7kld5v7d41hvcd7ws67cajxq8r9-python3.13-hatch-1.16.5 \
  /nix/store/9qf29qxsg7zfpc0fkvsjb139mkyiqwc2-python3.13-ipycanvas-0.14.3-dist \
  /nix/store/83vh30bngsyrs10n5sb4krvf2qg5q664-python3.14-crewai-cli-1.15.45 \
  /nix/store/xbap88vvx3j90f6l6hfylw14h9hr2dmv-python3.13-comfyui-manager-4.2.2 \
  /nix/store/g0slz195xj6hs9w7mjsh8x7z9kvby375-python3.14-crewai-1.15.45 \
  /nix/store/x6yqrlgczs729c9ni6xdjafyd7wrawv8-python3.14-bqscales-0.3.7 \
  /nix/store/hs961xbw42n92zi4xh1vvsds5nhsx4hn-python3.13-ipydatagrid-1.4.0-dist \
  /nix/store/j18hm1l1h09dhbvfjrpc9mai76lf12an-cherry-studio-2.2.3 \
  /nix/store/bhgd19b7n6bq4bf4730my131phbrs8k9-mnemosyne-2.10.1 \
  /nix/store/9767623qg6kf9i6lm8x64241hm4vmsig-python3.13-crewai-cli-1.15.45-dist \
  /nix/store/ql2jl6c056781q2p7vfx7mhs24rzp9v4-ki-ng-0.0.20a-dist \
  /nix/store/z1a3la8n2r9mhf83h618qiymsp9hxf2a-python3.14-kestra-2.0.0-dist \
  /nix/store/i4qfylccbaq882p435mgyw6ghyanspyg-anki-26.09.4-lib \
  /nix/store/3fzi5cysmfkzj0zlmsismllhyvxbvjcx-anki-26.09.4-man \
  /nix/store/yhqjl0rg2iajp2fv2zwlq0brrkh5cwbv-python3.13-py-build-cmake-0.5.1 \
  /nix/store/6s922j92cwlgm0d3zbz2rkkr33a488km-python3.13-py-build-cmake-0.5.1-dist \
  /nix/store/a7prqnfhafhdx54hv1zl6rjbgzsrab3x-python3.13-nox-2026.10.20-dist \
  /nix/store/fs9lpf03zv2dwjq590126p3bcjf1x4h2-python3.13-nox-2026.10.20 \
  /nix/store/6m7kzdr641qv5wrq2jl1v1k5mbn3wg6q-python3.14-amazon-ion-0.15.0 \
  /nix/store/5nz96rp29yqpw03c4y6yfnlf8falgvsr-python3.13-uv-0.13.10-dist \
  /nix/store/05rkpbhjzz9wfxyjwbn55bmdg51np9yz-python3.14-nox-2026.10.20-dist \
  /nix/store/jbiv1aa7m3228jj5wq5xzjk9mjqwkb2f-python3.13-bqplot-0.13.1 \
  /nix/store/wkmq5j05mcdk5vl77jz1n72kwmg2qnnm-python3.14-ipydatagrid-1.4.0-dist \
  /nix/store/jgfddfhv6q13x9wb573pd4capihysizn-python3.13-bqscales-0.3.7 \
  /nix/store/64axmsbq3yqhfm6y8xmsbjx7704bg9l1-mnemosyne-2.10.1-dist \
  /nix/store/pjyv8sjrgp141jkb9jbi3332gym7yisf-python3.14-comfyui-manager-4.2.2-dist \
  /nix/store/al6ks5qfxm6dg7xrg68k6jcsdpigxq7q-python3.13-bqplot-0.13.1-dist \
  /nix/store/1kzl5md1m7aplfvhl2zmq6cq6zhaf8x4-fromager-0.104.0-dist \
  /nix/store/bbiva1v8f53iz55k349gxifjd3kwglkc-python3.14-uv-0.13.10 \
  /nix/store/idzzfqvdzcjjs9p4ahpw8xskpmnm2y37-python3.13-hatch-1.16.5-dist \
  /nix/store/x25lqgnldnmdzwlhdmvf5lbdmm0nczni-python3.14-bqplot-0.13.1-dist \
  /nix/store/vlvsgn7xll91r57blwjn32qv625vzbkn-python3.14-crewai-1.15.45-dist \
  /nix/store/cm2if65dbqs5wr4a8wqf70358kyjcasx-python3.13-crewai-1.15.45 \
  /nix/store/cjln11jjamhl9jn64c0h1vxfjg1k9lif-python3.14-py-build-cmake-0.5.1 \
  /nix/store/x44a975sr26rvxsxa9203102xm145r9y-anki-26.09.4 \
  /nix/store/f8qh6675nmgwjydq5chbhky60mbvd3dy-python3.14-crewai-1.15.45 \
  /nix/store/avi0lc1k6id77j4db7svbznjg8vb51hw-python3.14-crewai-cli-1.15.45-dist \
  /nix/store/vnhzcb6zj3gs3ghc9sv36qw703vjrjnf-fromager-0.104.0 \
  /nix/store/hg7qgrip85zwaam72kydhgv86bpl94x6-python3.14-bqscales-0.3.7-dist \
  /nix/store/i787dacs9gl48chyjlzzdmphbrl8vsxq-python3.14-hatch-1.16.5 \
  /nix/store/9bz31zj8x7zmqh7xcj4x3j7gay5c599z-python3.14-bqplot-0.13.1 \
  /nix/store/n6q16xcmb32kgwahr20rbc1xww06a2hq-python3.13-uv-0.13.10 \
  /nix/store/ymv055gwqff6wznxqclccmp5pc57prxv-python3.14-gcovr-8.4-dist \
  /nix/store/kiwdna8gpd63wl051zhjl2icai1fl01y-python3.14-hatch-1.16.5-dist \
  /nix/store/cnn3c7877zjy8x5g596xizi0kpb1byyn-servo-0.8.0 \
  /nix/store/b32myqdmnf2rqdnr79ggz1m304pk3ij6-kirocrew-0.12.2-dist \
  /nix/store/kvmwy0iaqsg0mgk8xqmzxrdh83j3v5hi-python3.14-gcovr-8.4 \
  /nix/store/avx1gahqs9dyx1aml1qqz51lnd3rpmz9-python3.13-comfyui-manager-4.2.2-dist \
  /nix/store/mnpvc5q0kx9p81j9mlmi943fpy5xjd51-python3.14-crewai-1.15.45-dist \
  /nix/store/yblnl1cclbzg9g3f5yc3y1gzb0qxahyp-python3.13-ipydatagrid-1.4.0 \
  /nix/store/h5qxy5j61ybgkji8238gqkzb5issv333-python3.14-nox-2026.10.20 \
  /nix/store/nqd8frnkm95d69jlxcc30ksihy1snsg0-kirocrew-0.12.2 \
  /nix/store/jzhcp51y02r42dxrjs38q1jqfiay2707-python3.13-bqscales-0.3.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0ma3xq9nkx6wbf6mdjbh0pb06shzngn-python3.14-uv-0.13.10 \
  /nix/store/8n87va0x1r445v7pwm843nyn4imvvf37-fromager-0.104.0-dist \
  /nix/store/8hxsfd5ig8bqk5jasnn5yda72kcqkb0g-python3.14-crewai-1.15.45-dist \
  /nix/store/95bvib977z82krlksmp7i5bl8r4bxcmj-python3.14-hatch-1.16.5 \
  /nix/store/9d1xlmlz6xp7wjjw9wki0ikyqs3rc8kb-python3.14-uv-0.13.10-dist \
  /nix/store/8b6jhh8ky15k4alldksz96ybjrcj2w89-python3.13-ipydatagrid-1.4.0-dist \
  /nix/store/df4ps8f0a4fqvsg764ykbbl2gslzi8ml-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/di2dmv7yh7qs8s6y9h4729g4rl036l1w-python3.13-py-build-cmake-0.5.1-dist \
  /nix/store/57rc896fvlsynf1aksv0ncczvm8wfivj-python3.14-ipycanvas-0.14.3 \
  /nix/store/2afnmnqjmnkrc554sl82j4605krssnzl-python3.13-amazon-ion-0.15.0-dist \
  /nix/store/86381cznhzxp6ix7fngirwcvcz52sqa4-python3.14-hatch-1.16.5 \
  /nix/store/2qzrirz60rizlk8hgswqbfb5dr81paiz-python3.14-amazon-ion-0.15.0 \
  /nix/store/4x5ric0b93acnf2fm2vnzr4im3wpqywj-python3.13-crewai-1.15.45 \
  /nix/store/plyslh363n45z428qghn04dv00j27lkx-kirocrew-0.12.2-dist \
  /nix/store/mdra50pk9r3n1didwx3gzd3xhq6902sg-python3.13-bqscales-0.3.7 \
  /nix/store/wzdpsbjsgrja39l1hfymhp4cw55fx71h-python3.13-hatch-1.16.5 \
  /nix/store/4wh8kssx7qaw3ym71l70x0g10mlnahfj-python3.13-hatch-1.16.5-dist \
  /nix/store/cz5224k9y6d3639bwl22infiijn9vvmd-python3.14-crewai-cli-1.15.45 \
  /nix/store/f067vqacl0kj1p87bll3kfyad8rlsrr1-python3.13-py-build-cmake-0.5.1 \
  /nix/store/0y878nk85nyqn1mq1m7qigrl8d40f6n9-python3.13-comfyui-manager-4.2.2-dist \
  /nix/store/65kycak3h52q4v0cgv31ir4rlvxv387z-uv-0.13.10 \
  /nix/store/x15yl12f1lxkka6mpx9r4hmrg1ij6nbr-python3.14-kestra-2.0.0 \
  /nix/store/ax82b6xdhkkl4mg539iw1131qm0i3nhd-python3.13-crewai-1.15.45-dist \
  /nix/store/qbsfq153fsxkn7cp21k2jn3jcmb6x0k5-python3.14-gcovr-8.4-dist \
  /nix/store/vnw0d9cl12kjkkfwxqar3h4p81d67fhx-mnemosyne-2.10.1-dist \
  /nix/store/2aqkrljaz5bmxgiaxfdw0m0ivbflhjxp-python3.14-comfyui-manager-4.2.2-dist \
  /nix/store/0jh97crix68rd7y5as80zn5dh23bzq9n-python3.14-py-build-cmake-0.5.1 \
  /nix/store/g3sh9ghmgjmzs3y0gb7aqfb6z9y0ch9k-ki-ng-0.0.20a \
  /nix/store/vsmdgvk6g9n1c7j6qqp4ghd3wa8gz4xz-python3.13-kestra-2.0.0-dist \
  /nix/store/32yny05p2wqz3ypr5d5xc3xvvx7279r7-ki-ng-0.0.20a-dist \
  /nix/store/b0z4ly4njqg2m3a0azm9ls1kdxfws8hr-anki-26.09.4-man \
  /nix/store/j8mkng7ibhkgxi7s5risn4z0bzx8yv7q-python3.13-amazon-ion-0.15.0 \
  /nix/store/qxi96ccwbvdd1szjh4c077h4fwvnakh8-python3.13-bqscales-0.3.7-dist \
  /nix/store/3ba6h0sas84kzx1j94zb8avzdcykxwpr-python3.13-nox-2026.10.20-dist \
  /nix/store/7ss8xd3c7vlddfd933a6liwmbvalgzk0-python3.14-bqscales-0.3.7 \
  /nix/store/29is1kpbqr43qsd6606k770hn44vv3xy-orca-slicer-2.5.3-debug \
  /nix/store/h2vdyy1x8hwy3krjdxj2ghm4hcvi0qgs-anki-26.09.4 \
  /nix/store/idyzk98q805wggrdn10vdpqlakil8dn0-python3.14-ipydatagrid-1.4.0-dist \
  /nix/store/dmraqagh9iakd5i9xq29vlxa39lya7c6-python3.14-nox-2026.10.20 \
  /nix/store/k3s1x7pan611l8xfgl2881ykygpg96zc-python3.13-ipydatagrid-1.4.0 \
  /nix/store/vs4nb3sbf20pyzh67nc4jp8lwrj8gmv6-anki-26.09.4-doc \
  /nix/store/rigqywbbb90rcf2fd07ywv7g0z56r9s5-anki-26.09.4-lib \
  /nix/store/fhcy2n1568cfnh567hqg3n0vqxwb3kxq-python3.14-comfyui-manager-4.2.2 \
  /nix/store/5qhpvaxcvx07h6gnx3krv8nvwh4zgfs5-python3.14-gcovr-8.4 \
  /nix/store/pqy023za4cfflwvmxywsbj9xw1pg5bys-python3.14-ipycanvas-0.14.3-dist \
  /nix/store/6ycqxmjs5fcqz8mrrsjb58g5rn85j4ky-orca-slicer-2.5.3 \
  /nix/store/cy4shbhhv3kgsgvr8p26jfk83p4zh9zh-python3.13-ipycanvas-0.14.3-dist \
  /nix/store/4phwdv7jl37hmijrdc9n5lbj4fc5hnda-python3.13-ipycanvas-0.14.3 \
  /nix/store/vgfa10h6k5fdqpgimw1s2jp4l9bhfs7l-mnemosyne-2.10.1 \
  /nix/store/kzbv315v0xf3rh1cwsv5q9hxkp7spd7m-python3.13-uv-0.13.10-dist \
  /nix/store/lcrrg2dvbyi2v5zbhrmfb22rcc73xj2z-python3.13-bqplot-0.13.1-dist \
  /nix/store/cdpizl7ysk7ysmz5527wjm0xmq40a7h5-python3.13-uv-0.13.10 \
  /nix/store/3yxmwlicbpdxv7m5v9hvwxcanfq42z4c-windmill-1.839.0 \
  /nix/store/wnzn74v0rm9lcr7fgrrlhc0d8ydjkpsr-python3.13-kestra-2.0.0 \
  /nix/store/6f2qrn458k8326bg4f4vpqmvrzll5ygf-python3.14-nox-2026.10.20-dist \
  /nix/store/50ac5zf3849bsfhz92mwpxpgzwpg2kad-servo-0.8.0 \
  /nix/store/wzd2dgivnjm2imcnrbrb8l160xaqkjwv-fromager-0.104.0 \
  /nix/store/26f5vanxjwby0z0jc9i7jk9ldpqh3zdm-python3.13-crewai-cli-1.15.45-dist \
  /nix/store/175viy0m3hy83ldlvz8fjwirdr3g4n88-python3.13-comfyui-manager-4.2.2 \
  /nix/store/l1b28zpm08l2q7f7h69xnghcwljvi45y-python3.14-kestra-2.0.0-dist \
  /nix/store/i1kd7slrzdhrgyzglbrmf43jrr2zz14b-python3.13-bqplot-0.13.1 \
  /nix/store/pjp9zzcllf20s48w2hja829k89bm5x02-python3.14-ipydatagrid-1.4.0 \
  /nix/store/a89qqm0mhs1kcip4z13xilxkmlzfqs9b-python3.13-crewai-cli-1.15.45 \
  /nix/store/x31v5bqbz78jaigvl7d5bqs3fzqpsi8s-python3.14-hatch-1.16.5-dist \
  /nix/store/hf2sbcs2f6amydqyib1ivf9mi9x20m91-python3.14-bqplot-0.13.1-dist \
  /nix/store/ppzqxg98yf1mjahabnlbbzxcpi8pl4vk-python3.14-crewai-1.15.45-dist \
  /nix/store/niq4lyhr06s1k9h97yhjjb5qh0xh09ym-kirocrew-0.12.2 \
  /nix/store/wmk3pvd986xbykas0v5jvz6rbwyb3nnb-python3.13-nox-2026.10.20 \
  /nix/store/f85ckj03k4iydc1v2db97rjl3qzdzmbb-python3.14-crewai-1.15.45 \
  /nix/store/acqlwpj0vaggv2gjfnm1lyvi8pwg90bb-python3.14-crewai-cli-1.15.45-dist \
  /nix/store/gmch0gwdi2dd193li7l0m1rdjg1h47w1-cherry-studio-2.2.3 \
  /nix/store/0c716pjvmynn2ymvyw3idiajr8fkrwb0-python3.14-hatch-1.16.5-dist \
  /nix/store/2s3iricndxn98l9d44ss1q63xwgm0lrm-python3.14-bqscales-0.3.7-dist \
  /nix/store/ix3c69ih7f4jyd1s98wyw0kg7xc6i6wa-python3.14-bqplot-0.13.1 \
  /nix/store/wvyq9jrdsk38h0qccj8mn0dq0m2xw7gd-python3.14-py-build-cmake-0.5.1-dist \
  /nix/store/9gjsw1x407rs5wigncv0qj7c8hci5iwk-python3.14-crewai-1.15.45
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f0xanc78k30z26wwfipqvzzq2mwaymg-python3.13-comfyui-manager-4.2.2 \
  /nix/store/yhd0ssq67wqv7lh2jj5yzyimq5anyia4-python3.13-py-build-cmake-0.5.1-dist \
  /nix/store/jwhlvqckaqhwr79xmr0yk8bq7q171wh1-python3.14-uv-0.13.10 \
  /nix/store/3y01d6aq0519zyah4rckwgg6pnawnzmn-python3.13-crewai-cli-1.15.45-dist \
  /nix/store/wfyjc0rxfididc7v2l5q9i9cg15i4cs6-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/3wifikxm4f6g386lhbgqz9rwmi6dm0r1-python3.14-nox-2026.10.20-dist \
  /nix/store/df7ppilz1mjf80f9lziv8cx6mrb0j6sw-python3.13-bqplot-0.13.1 \
  /nix/store/k9yrn12jz7j641p49l0l2slapsnq14g8-python3.13-hatch-1.16.5 \
  /nix/store/f6vq7cp6xpk2c9jy5dx1fszfk60dw0qh-anki-26.09.4-doc \
  /nix/store/3wc3z4x45dj0zi7sw8r8yimwyawl99kd-python3.13-bqplot-0.13.1-dist \
  /nix/store/9wjvjrqdk6467r6bh8hq9qiw52a290yz-mnemosyne-2.10.1-dist \
  /nix/store/6n3sl10bjsqz6vlqkxdhs4k2q5sq2lcw-anki-26.09.4 \
  /nix/store/whchwyp5zxkg9d0a3bm7md0yd0mwga16-python3.14-bqplot-0.13.1 \
  /nix/store/n7d8alxvc0w26mgvq1cpdw2vrir0fr5i-python3.13-amazon-ion-0.15.0 \
  /nix/store/b9fnbikd0bc4fkccym46rzibv6032sz0-python3.14-py-build-cmake-0.5.1 \
  /nix/store/68imm44v8qz5qp9x1yyzv50vsss7arfi-python3.14-ipycanvas-0.14.3-dist \
  /nix/store/hplq0qrrad202y0c32mssg806ayaxlng-python3.13-py-build-cmake-0.5.1 \
  /nix/store/j3q6qh7w3x8gvz1lidgmzq53f2qfyqn5-python3.13-ipycanvas-0.14.3-dist \
  /nix/store/xk8rq1kmf9jwvw8l70ghiajxr59v6ap5-python3.14-ipydatagrid-1.4.0 \
  /nix/store/8bp246pzclm212dvcc5rh2h7vy3l35gf-python3.13-uv-0.13.10 \
  /nix/store/l43zzjqrmvxmx38rl71r4bafcj43cj70-ki-ng-0.0.20a-dist \
  /nix/store/p5qrbx9qjqrk722pvv8pagnwjz4aax4n-python3.13-comfyui-manager-4.2.2-dist \
  /nix/store/psidzc38qrxz3arqc5d9134l38025f7q-python3.14-ipycanvas-0.14.3 \
  /nix/store/lpkmasfk8s17l913h4p39qrmknf0ilfi-python3.13-hatch-1.16.5-dist \
  /nix/store/1vs2f49b7d3752pg1icl0qy6f58n39pn-python3.13-bqscales-0.3.7 \
  /nix/store/9jfrifz9y3sb9c1rpkj2h9ssqcdp9jlq-python3.13-ipycanvas-0.14.3 \
  /nix/store/g6a883mkw18p8hbggqr4hqglkld50hva-python3.13-ipydatagrid-1.4.0 \
  /nix/store/az7ig4s507bqhayqjqa8jyk4987cn72k-cherry-studio-2.2.3 \
  /nix/store/85wxadqv6ds87knmn3pnxva93dp7xzcr-fromager-0.104.0-dist \
  /nix/store/78idmriz5l4yp3905ybljrrmwawpr8wl-python3.14-bqplot-0.13.1-dist \
  /nix/store/7z37fk15v6ifzq6ibls5xizawy75px7d-python3.14-crewai-cli-1.15.45 \
  /nix/store/9c1jvma6b555ndkxl1cp4hd97myyk0k5-python3.14-bqscales-0.3.7-dist \
  /nix/store/nzbvln2r35h4225i3s751iikgzwb99k1-uv-0.13.10 \
  /nix/store/rgjlikdm1i2papkxq4jdssrr0lpgkybs-python3.13-bqscales-0.3.7-dist \
  /nix/store/7pc6sbcrczsx4my0vx6wwpcw9djqn52d-anki-26.09.4-man \
  /nix/store/gw5ifis3dsksqz6prmb7rsljknn08vyl-kirocrew-0.12.2 \
  /nix/store/j07sf6qzkqnkb5w0zcw5rjx56as00xpp-python3.14-hatch-1.16.5 \
  /nix/store/ib0cb95zl72as81ksfy4scvx8dvqazcj-python3.14-hatch-1.16.5 \
  /nix/store/z7qbq8yvk3lv4fxcr24ww4bsz1wp19lh-python3.14-amazon-ion-0.15.0 \
  /nix/store/la7b60jpyyjczapb3gkzq01nphaj79dz-python3.13-nox-2026.10.20 \
  /nix/store/9k09bxgr3m43314snxw2hw7p43a0swfs-ki-ng-0.0.20a \
  /nix/store/3bvpn7pp8mb6yj0qq06yph855k0n2kyq-python3.13-nox-2026.10.20-dist \
  /nix/store/fvpcsxfl5v0hx933ln5vhm7h3q3avnvb-python3.14-nox-2026.10.20 \
  /nix/store/26rr7ymadffpzf90zhnzwrmwbyq5w4xi-python3.14-py-build-cmake-0.5.1-dist \
  /nix/store/hjrfppv5jqizkhgixa132y1p97mp67di-anki-26.09.4-lib \
  /nix/store/cq0aqzj3hvf7nf1wa1y1jls76snaxq9y-fromager-0.104.0 \
  /nix/store/cy1p2qbn7nynywv6rf2hkd35rf11ajx6-python3.14-ipydatagrid-1.4.0-dist \
  /nix/store/wkr3f559xxgaz6qmqk1rb10hrfpk350l-python3.14-uv-0.13.10-dist \
  /nix/store/vkr04amvp8m4vvi8avw3shc9z4nxkywh-kirocrew-0.12.2-dist \
  /nix/store/gb9j91k0z4w9dm009cwyjha0ymwyp7pf-python3.14-hatch-1.16.5-dist \
  /nix/store/5wbpyxf9zjhmafwxpxjqjx68dy0gz91i-mnemosyne-2.10.1 \
  /nix/store/gvg9zlvv823ak78y7hx5qqsgqaad32bz-python3.14-comfyui-manager-4.2.2 \
  /nix/store/a73ifwq5ffd9b5v3a0d6v7296719mdfq-python3.14-crewai-cli-1.15.45-dist \
  /nix/store/lrl8qh574cj2a6zmc0ppdzjnck8zsvmw-python3.13-amazon-ion-0.15.0-dist \
  /nix/store/awhqaiy4qzhakzgwdkmla539rkldilq4-python3.13-crewai-cli-1.15.45 \
  /nix/store/yw9pjdhvlzi61p034zpshxrx0pdkgami-python3.13-ipydatagrid-1.4.0-dist \
  /nix/store/bprkx2vhzd0gbj3s6pz226lafs31czjl-python3.14-bqscales-0.3.7 \
  /nix/store/p0cpfkwrvny7356gniqg9a66aq8x8slp-servo-0.8.0 \
  /nix/store/zza1xa8mf69a24b95dfj3xvqgsgkfr7w-python3.14-hatch-1.16.5-dist \
  /nix/store/zy58f4ahdh8ijihbyl07sni01njk81rl-python3.14-comfyui-manager-4.2.2-dist \
  /nix/store/czr5jqsnfqf7m33c1yii99xr6hw1vc98-python3.14-gcovr-8.4 \
  /nix/store/48agchvh0mg8fnnk732cm0lcvhsj7nf1-python3.13-uv-0.13.10-dist \
  /nix/store/5x9c1aasq1cc4cfkah5r83hnjara3j78-python3.14-gcovr-8.4-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- openllm

  :white_check_mark: 39 packages built:

- cherry-studio
- anki
- gcovr
- hatch
- fromager
- ki-ng
- mnemosyne
- crewai
- kirocrew
- python313Packages.amazon-ion
- python313Packages.bqscales
- python313Packages.bqplot
- orca-slicer
- python313Packages.comfyui-manager
- python313Packages.hatch
- python313Packages.crewai-cli
- python313Packages.ipycanvas
- python313Packages.kestra
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.comfyui-manager
- python314Packages.crewai
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.ipycanvas
- python313Packages.crewai
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- python314Packages.ipydatagrid
- uv
- python313Packages.ipydatagrid
- windmill
- servo

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mistral-vibe
- openllm

  :white_check_mark: 39 packages built:

- anki
- cherry-studio
- gcovr
- hatch
- fromager
- ki-ng
- mnemosyne
- crewai
- kirocrew
- python313Packages.amazon-ion
- python313Packages.bqscales
- python313Packages.bqplot
- python313Packages.comfyui-manager
- python313Packages.crewai-cli
- python313Packages.hatch
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.kestra
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.comfyui-manager
- python314Packages.crewai
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.ipycanvas
- python314Packages.ipydatagrid
- python314Packages.kestra
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- servo
- uv
- python313Packages.crewai
- windmill
- orca-slicer

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mistral-vibe
- openllm

  :white_check_mark: 32 packages built:

- anki
- cherry-studio
- fromager
- gcovr
- hatch
- ki-ng
- kirocrew
- mnemosyne
- python313Packages.amazon-ion
- python313Packages.bqplot
- python313Packages.bqscales
- python313Packages.comfyui-manager
- python313Packages.crewai-cli
- python313Packages.hatch
- python313Packages.ipycanvas
- python313Packages.ipydatagrid
- python313Packages.nox
- python313Packages.py-build-cmake
- python313Packages.uv
- python314Packages.amazon-ion
- python314Packages.bqplot
- python314Packages.bqscales
- python314Packages.comfyui-manager
- python314Packages.crewai-cli
- python314Packages.hatch
- python314Packages.ipycanvas
- python314Packages.ipydatagrid
- python314Packages.nox
- python314Packages.py-build-cmake
- python314Packages.uv
- servo
- uv
