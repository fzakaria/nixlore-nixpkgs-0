From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] treewide: remove `disabled = pythonOlder "3.6"`
Date: Sat, 19 Jul 2025 09:22:41 +0000
Message-ID: <426616.patch.389112ab4a9f@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616/commits/389112ab4a9ffa2be8afbfd0bba7e7d6152ab451
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gorilla-cli/package.nix                         | 2 --
 pkgs/by-name/ni/nimbo/package.nix                               | 1 -
 pkgs/by-name/pw/pwgen-secure/package.nix                        | 1 -
 pkgs/by-name/py/pylode/package.nix                              | 2 --
 pkgs/by-name/sh/shot-scraper/package.nix                        | 2 --
 pkgs/by-name/so/soco-cli/package.nix                            | 2 --
 pkgs/by-name/us/usbrip/package.nix                              | 2 --
 pkgs/by-name/xx/xxh/package.nix                                 | 1 -
 pkgs/development/python-modules/advantage-air/default.nix       | 2 --
 pkgs/development/python-modules/aioextensions/default.nix       | 1 -
 pkgs/development/python-modules/aiohttp-apispec/default.nix     | 2 --
 pkgs/development/python-modules/aiohttp-basicauth/default.nix   | 2 --
 pkgs/development/python-modules/aiohttp-swagger/default.nix     | 2 --
 pkgs/development/python-modules/aiohttp-wsgi/default.nix        | 1 -
 pkgs/development/python-modules/aiomultiprocess/default.nix     | 2 --
 pkgs/development/python-modules/aiopulse/default.nix            | 2 --
 pkgs/development/python-modules/aioredis/default.nix            | 2 --
 pkgs/development/python-modules/aioserial/default.nix           | 2 --
 pkgs/development/python-modules/aiosmtpd/default.nix            | 2 --
 pkgs/development/python-modules/aiowinreg/default.nix           | 2 --
 pkgs/development/python-modules/aioymaps/default.nix            | 2 --
 pkgs/development/python-modules/airtouch4pyapi/default.nix      | 2 --
 pkgs/development/python-modules/alembic/default.nix             | 2 --
 pkgs/development/python-modules/angrcli/default.nix             | 2 --
 pkgs/development/python-modules/angrop/default.nix              | 2 --
 pkgs/development/python-modules/ansible-pylibssh/default.nix    | 2 --
 .../python-modules/antlr4-python3-runtime/default.nix           | 2 --
 pkgs/development/python-modules/aria2p/default.nix              | 2 --
 pkgs/development/python-modules/asks/default.nix                | 2 --
 pkgs/development/python-modules/asmog/default.nix               | 2 --
 pkgs/development/python-modules/async-dns/default.nix           | 1 -
 pkgs/development/python-modules/async-timeout/default.nix       | 2 --
 pkgs/development/python-modules/asynccmd/default.nix            | 2 --
 pkgs/development/python-modules/asyncio-throttle/default.nix    | 1 -
 pkgs/development/python-modules/asyncssh/default.nix            | 2 --
 pkgs/development/python-modules/auroranoaa/default.nix          | 2 --
 pkgs/development/python-modules/azure-batch/default.nix         | 2 --
 pkgs/development/python-modules/azure-keyvault/default.nix      | 2 --
 pkgs/development/python-modules/azure-mgmt-media/default.nix    | 2 --
 pkgs/development/python-modules/azure-mgmt-msi/default.nix      | 2 --
 pkgs/development/python-modules/bbox/default.nix                | 2 --
 pkgs/development/python-modules/bc-python-hcl2/default.nix      | 2 --
 pkgs/development/python-modules/bcrypt/3.nix                    | 2 --
 pkgs/development/python-modules/bcrypt/default.nix              | 2 --
 pkgs/development/python-modules/bitvavo-aio/default.nix         | 1 -
 pkgs/development/python-modules/black-macchiato/default.nix     | 2 --
 pkgs/development/python-modules/block-io/default.nix            | 2 --
 pkgs/development/python-modules/boilerpy3/default.nix           | 2 --
 pkgs/development/python-modules/borb/default.nix                | 2 --
 pkgs/development/python-modules/bqscales/default.nix            | 1 -
 pkgs/development/python-modules/bravia-tv/default.nix           | 1 -
 pkgs/development/python-modules/brelpy/default.nix              | 2 --
 pkgs/development/python-modules/bugwarrior/default.nix          | 1 -
 pkgs/development/python-modules/bump2version/default.nix        | 2 --
 pkgs/development/python-modules/bytecode/default.nix            | 1 -
 pkgs/development/python-modules/cachelib/default.nix            | 1 -
 pkgs/development/python-modules/cachey/default.nix              | 1 -
 pkgs/development/python-modules/certbot-dns-ovh/default.nix     | 1 -
 pkgs/development/python-modules/certbot-dns-rfc2136/default.nix | 1 -
 pkgs/development/python-modules/certbot-dns-route53/default.nix | 1 -
 pkgs/development/python-modules/chardet/default.nix             | 1 -
 pkgs/development/python-modules/checksumdir/default.nix         | 2 --
 pkgs/development/python-modules/ckcc-protocol/default.nix       | 2 --
 pkgs/development/python-modules/cli-helpers/default.nix         | 2 --
 pkgs/development/python-modules/cloudpickle/default.nix         | 2 --
 pkgs/development/python-modules/cmarkgfm/default.nix            | 2 --
 pkgs/development/python-modules/cobs/default.nix                | 2 --
 pkgs/development/python-modules/construct/default.nix           | 2 --
 pkgs/development/python-modules/container-inspector/default.nix | 2 --
 pkgs/development/python-modules/contextlib2/default.nix         | 2 --
 pkgs/development/python-modules/crashtest/default.nix           | 1 -
 pkgs/development/python-modules/csaf-tool/default.nix           | 2 --
 pkgs/development/python-modules/csvw/default.nix                | 2 --
 pkgs/development/python-modules/dacite/default.nix              | 2 --
 pkgs/development/python-modules/darkdetect/default.nix          | 2 --
 pkgs/development/python-modules/dask-mpi/default.nix            | 2 --
 .../python-modules/datasette-template-sql/default.nix           | 2 --
 pkgs/development/python-modules/dbutils/default.nix             | 2 --
 pkgs/development/python-modules/deezer-py/default.nix           | 1 -
 pkgs/development/python-modules/dicom-numpy/default.nix         | 2 --
 pkgs/development/python-modules/dicomweb-client/default.nix     | 2 --
 pkgs/development/python-modules/dipy/default.nix                | 2 --
 pkgs/development/python-modules/diskcache/default.nix           | 2 --
 pkgs/development/python-modules/django-appconf/default.nix      | 2 --
 .../python-modules/django-configurations/default.nix            | 2 --
 .../python-modules/django-encrypted-model-fields/default.nix    | 1 -
 .../python-modules/django-graphiql-debug-toolbar/default.nix    | 1 -
 pkgs/development/python-modules/django-json-widget/default.nix  | 2 --
 pkgs/development/python-modules/django-redis/default.nix        | 2 --
 pkgs/development/python-modules/djangorestframework/default.nix | 1 -
 pkgs/development/python-modules/dtw-python/default.nix          | 2 --
 pkgs/development/python-modules/dufte/default.nix               | 1 -
 pkgs/development/python-modules/dwdwfsapi/default.nix           | 2 --
 pkgs/development/python-modules/e3-core/default.nix             | 2 --
 pkgs/development/python-modules/echo/default.nix                | 2 --
 pkgs/development/python-modules/edlib/default.nix               | 2 --
 pkgs/development/python-modules/entrance/default.nix            | 1 -
 pkgs/development/python-modules/entrypoints/default.nix         | 2 --
 pkgs/development/python-modules/execnb/default.nix              | 2 --
 pkgs/development/python-modules/expandvars/default.nix          | 2 --
 pkgs/development/python-modules/faadelays/default.nix           | 2 --
 pkgs/development/python-modules/fastavro/default.nix            | 2 --
 pkgs/development/python-modules/fastdownload/default.nix        | 1 -
 pkgs/development/python-modules/fastprogress/default.nix        | 1 -
 pkgs/development/python-modules/feedgenerator/default.nix       | 1 -
 pkgs/development/python-modules/feedparser/default.nix          | 2 --
 pkgs/development/python-modules/filebrowser-safe/default.nix    | 2 --
 pkgs/development/python-modules/flake8-length/default.nix       | 2 --
 pkgs/development/python-modules/flask-api/default.nix           | 2 --
 pkgs/development/python-modules/flask-dramatiq/default.nix      | 2 --
 pkgs/development/python-modules/flask-sock/default.nix          | 2 --
 pkgs/development/python-modules/flask-socketio/default.nix      | 2 --
 pkgs/development/python-modules/flexmock/default.nix            | 2 --
 pkgs/development/python-modules/flowlogs-reader/default.nix     | 2 --
 pkgs/development/python-modules/formbox/default.nix             | 1 -
 pkgs/development/python-modules/frozendict/default.nix          | 2 --
 pkgs/development/python-modules/ftputil/default.nix             | 2 --
 pkgs/development/python-modules/funcparserlib/default.nix       | 2 --
 pkgs/development/python-modules/gcsa/default.nix                | 1 -
 pkgs/development/python-modules/geoip2/default.nix              | 2 --
 pkgs/development/python-modules/goalzero/default.nix            | 2 --
 pkgs/development/python-modules/gplaycli/default.nix            | 2 --
 pkgs/development/python-modules/gpxpy/default.nix               | 1 -
 pkgs/development/python-modules/gradient-utils/default.nix      | 2 --
 pkgs/development/python-modules/grafanalib/default.nix          | 2 --
 pkgs/development/python-modules/graphene-django/default.nix     | 2 --
 pkgs/development/python-modules/graphql-core/default.nix        | 2 --
 pkgs/development/python-modules/graphql-server-core/default.nix | 1 -
 pkgs/development/python-modules/grappelli-safe/default.nix      | 2 --
 pkgs/development/python-modules/greynoise/default.nix           | 2 --
 pkgs/development/python-modules/grpcio-status/default.nix       | 2 --
 pkgs/development/python-modules/gssapi/default.nix              | 2 --
 .../python-modules/gtfs-realtime-bindings/default.nix           | 2 --
 pkgs/development/python-modules/h11/default.nix                 | 1 -
 pkgs/development/python-modules/hatasmota/default.nix           | 2 --
 pkgs/development/python-modules/hiredis/default.nix             | 2 --
 pkgs/development/python-modules/hmmlearn/default.nix            | 2 --
 pkgs/development/python-modules/homepluscontrol/default.nix     | 1 -
 pkgs/development/python-modules/hsluv/default.nix               | 1 -
 pkgs/development/python-modules/hstspreload/default.nix         | 2 --
 pkgs/development/python-modules/hydrawiser/default.nix          | 1 -
 pkgs/development/python-modules/hypothesis-auto/default.nix     | 2 --
 pkgs/development/python-modules/icontract/default.nix           | 2 --
 pkgs/development/python-modules/imaplib2/default.nix            | 2 --
 pkgs/development/python-modules/iminuit/default.nix             | 2 --
 pkgs/development/python-modules/importlib-resources/default.nix | 2 --
 pkgs/development/python-modules/indexed-bzip2/default.nix       | 2 --
 pkgs/development/python-modules/indexed-zstd/default.nix        | 2 --
 .../python-modules/intensity-normalization/default.nix          | 2 --
 pkgs/development/python-modules/invisible-watermark/default.nix | 1 -
 pkgs/development/python-modules/invocations/default.nix         | 2 --
 pkgs/development/python-modules/ipfshttpclient/default.nix      | 1 -
 pkgs/development/python-modules/ipwhl/default.nix               | 1 -
 pkgs/development/python-modules/irctokens/default.nix           | 2 --
 pkgs/development/python-modules/iso3166/default.nix             | 2 --
 pkgs/development/python-modules/itsdangerous/default.nix        | 2 --
 pkgs/development/python-modules/janus/default.nix               | 2 --
 pkgs/development/python-modules/jaraco-text/default.nix         | 2 --
 pkgs/development/python-modules/jc/default.nix                  | 1 -
 pkgs/development/python-modules/jedi/default.nix                | 2 --
 .../python-modules/jellyfin-apiclient-python/default.nix        | 2 --
 pkgs/development/python-modules/json-home-client/default.nix    | 2 --
 pkgs/development/python-modules/jsonlines/default.nix           | 2 --
 pkgs/development/python-modules/jupysql-plugin/default.nix      | 1 -
 pkgs/development/python-modules/jupyter-repo2docker/default.nix | 2 --
 pkgs/development/python-modules/jwt/default.nix                 | 2 --
 pkgs/development/python-modules/keyring-pass/default.nix        | 1 -
 .../python-modules/keyrings-passwordstore/default.nix           | 1 -
 pkgs/development/python-modules/kubernetes/default.nix          | 2 --
 pkgs/development/python-modules/lacrosse-view/default.nix       | 2 --
 pkgs/development/python-modules/lastversion/default.nix         | 2 --
 pkgs/development/python-modules/lcov-cobertura/default.nix      | 1 -
 pkgs/development/python-modules/ldaptor/default.nix             | 1 -
 pkgs/development/python-modules/lexid/default.nix               | 1 -
 pkgs/development/python-modules/libcloud/default.nix            | 2 --
 pkgs/development/python-modules/libversion/default.nix          | 2 --
 pkgs/development/python-modules/limnoria/default.nix            | 2 --
 pkgs/development/python-modules/linkify-it-py/default.nix       | 2 --
 pkgs/development/python-modules/lion-pytorch/default.nix        | 1 -
 pkgs/development/python-modules/logilab/common.nix              | 2 --
 pkgs/development/python-modules/lupupy/default.nix              | 2 --
 pkgs/development/python-modules/markdown-it-py/default.nix      | 2 --
 .../python-modules/marshmallow-polyfield/default.nix            | 2 --
 pkgs/development/python-modules/mathlibtools/default.nix        | 2 --
 pkgs/development/python-modules/mbddns/default.nix              | 2 --
 pkgs/development/python-modules/mdit-py-plugins/default.nix     | 2 --
 pkgs/development/python-modules/mdurl/default.nix               | 2 --
 pkgs/development/python-modules/medpy/default.nix               | 2 --
 pkgs/development/python-modules/minidump/default.nix            | 2 --
 pkgs/development/python-modules/minimock/default.nix            | 2 --
 pkgs/development/python-modules/mock/default.nix                | 2 --
 pkgs/development/python-modules/mpd2/default.nix                | 2 --
 pkgs/development/python-modules/mss/default.nix                 | 2 --
 pkgs/development/python-modules/murmurhash/default.nix          | 2 --
 pkgs/development/python-modules/mutf8/default.nix               | 2 --
 pkgs/development/python-modules/mwclient/default.nix            | 2 --
 pkgs/development/python-modules/ndspy/default.nix               | 2 --
 pkgs/development/python-modules/netifaces-plus/default.nix      | 2 --
 pkgs/development/python-modules/niluclient/default.nix          | 2 --
 pkgs/development/python-modules/notify-py/default.nix           | 2 --
 pkgs/development/python-modules/numba-scipy/default.nix         | 2 --
 pkgs/development/python-modules/ocifs/default.nix               | 2 --
 pkgs/development/python-modules/omegaconf/default.nix           | 2 --
 pkgs/development/python-modules/ondilo/default.nix              | 2 --
 pkgs/development/python-modules/open-garage/default.nix         | 2 --
 pkgs/development/python-modules/openerz-api/default.nix         | 2 --
 pkgs/development/python-modules/openhomedevice/default.nix      | 2 --
 pkgs/development/python-modules/overly/default.nix              | 2 --
 pkgs/development/python-modules/palace/default.nix              | 2 --
 pkgs/development/python-modules/parso/default.nix               | 1 -
 pkgs/development/python-modules/pdunehd/default.nix             | 2 --
 pkgs/development/python-modules/pefile/default.nix              | 2 --
 pkgs/development/python-modules/persist-queue/default.nix       | 2 --
 pkgs/development/python-modules/pgpy/default.nix                | 2 --
 pkgs/development/python-modules/phone-modem/default.nix         | 2 --
 pkgs/development/python-modules/pijuice/default.nix             | 1 -
 .../python-modules/pip-requirements-parser/default.nix          | 2 --
 pkgs/development/python-modules/pipdate/default.nix             | 1 -
 pkgs/development/python-modules/plaid-python/default.nix        | 2 --
 pkgs/development/python-modules/pot/default.nix                 | 2 --
 pkgs/development/python-modules/pproxy/default.nix              | 2 --
 pkgs/development/python-modules/ppscore/default.nix             | 2 --
 .../python-modules/preprocess-cancellation/default.nix          | 1 -
 pkgs/development/python-modules/priority/default.nix            | 2 --
 pkgs/development/python-modules/protonup-ng/default.nix         | 1 -
 pkgs/development/python-modules/pure-python-adb/default.nix     | 2 --
 pkgs/development/python-modules/py-canary/default.nix           | 2 --
 pkgs/development/python-modules/py3langid/default.nix           | 2 --
 pkgs/development/python-modules/pybbox/default.nix              | 2 --
 pkgs/development/python-modules/pycairo/default.nix             | 2 --
 pkgs/development/python-modules/pycasbin/default.nix            | 2 --
 pkgs/development/python-modules/pyclimacell/default.nix         | 1 -
 pkgs/development/python-modules/pycontrol4/default.nix          | 2 --
 pkgs/development/python-modules/pycritty/default.nix            | 1 -
 pkgs/development/python-modules/pydelijn/default.nix            | 2 --
 pkgs/development/python-modules/pydocstyle/default.nix          | 2 --
 pkgs/development/python-modules/pydoods/default.nix             | 2 --
 pkgs/development/python-modules/pydruid/default.nix             | 2 --
 pkgs/development/python-modules/pyexiftool/default.nix          | 2 --
 pkgs/development/python-modules/pyface/default.nix              | 2 --
 pkgs/development/python-modules/pyflexit/default.nix            | 2 --
 pkgs/development/python-modules/pyfreedompro/default.nix        | 2 --
 pkgs/development/python-modules/pyglet/default.nix              | 1 -
 pkgs/development/python-modules/pygltflib/default.nix           | 2 --
 pkgs/development/python-modules/pyhive-integration/default.nix  | 2 --
 pkgs/development/python-modules/pyhomepilot/default.nix         | 1 -
 pkgs/development/python-modules/pyhomeworks/default.nix         | 2 --
 pkgs/development/python-modules/pykulersky/default.nix          | 2 --
 pkgs/development/python-modules/pylddwrap/default.nix           | 1 -
 pkgs/development/python-modules/pylgnetcast/default.nix         | 2 --
 pkgs/development/python-modules/pylnk3/default.nix              | 2 --
 pkgs/development/python-modules/pyls-flake8/default.nix         | 1 -
 pkgs/development/python-modules/pynacl/default.nix              | 2 --
 pkgs/development/python-modules/pynello/default.nix             | 2 --
 pkgs/development/python-modules/pynx584/default.nix             | 2 --
 pkgs/development/python-modules/pyombi/default.nix              | 2 --
 pkgs/development/python-modules/pyps4-2ndscreen/default.nix     | 2 --
 pkgs/development/python-modules/pyradiomics/default.nix         | 2 --
 pkgs/development/python-modules/pyradios/default.nix            | 2 --
 pkgs/development/python-modules/pyrmvtransport/default.nix      | 2 --
 pkgs/development/python-modules/pysatochip/default.nix          | 1 -
 pkgs/development/python-modules/pysdcp/default.nix              | 2 --
 pkgs/development/python-modules/pysecuritas/default.nix         | 2 --
 pkgs/development/python-modules/pyslurm/default.nix             | 2 --
 pkgs/development/python-modules/pyspice/default.nix             | 1 -
 pkgs/development/python-modules/pysqlitecipher/default.nix      | 2 --
 pkgs/development/python-modules/pytest-freezer/default.nix      | 2 --
 pkgs/development/python-modules/pytest-harvest/default.nix      | 2 --
 pkgs/development/python-modules/pytest-html/default.nix         | 2 --
 pkgs/development/python-modules/pytest-localserver/default.nix  | 2 --
 pkgs/development/python-modules/pytest-mockservers/default.nix  | 1 -
 pkgs/development/python-modules/pytest-relaxed/default.nix      | 2 --
 pkgs/development/python-modules/pytest-subprocess/default.nix   | 2 --
 pkgs/development/python-modules/python-awair/default.nix        | 1 -
 pkgs/development/python-modules/python-google-nest/default.nix  | 2 --
 pkgs/development/python-modules/python-ldap/default.nix         | 2 --
 pkgs/development/python-modules/python-mpv-jsonipc/default.nix  | 1 -
 pkgs/development/python-modules/python-poppler/default.nix      | 2 --
 pkgs/development/python-modules/python-rabbitair/default.nix    | 2 --
 pkgs/development/python-modules/python-snap7/default.nix        | 2 --
 .../development/python-modules/python-twitch-client/default.nix | 2 --
 pkgs/development/python-modules/pytm/default.nix                | 1 -
 pkgs/development/python-modules/pytransportnsw/default.nix      | 2 --
 pkgs/development/python-modules/pyvcd/default.nix               | 1 -
 pkgs/development/python-modules/pyvesync/default.nix            | 2 --
 pkgs/development/python-modules/pyw215/default.nix              | 2 --
 pkgs/development/python-modules/pywebpush/default.nix           | 2 --
 pkgs/development/python-modules/pyyaml-env-tag/default.nix      | 1 -
 pkgs/development/python-modules/pyzmq/default.nix               | 2 --
 pkgs/development/python-modules/qemu/default.nix                | 2 --
 pkgs/development/python-modules/qiskit-aer/default.nix          | 2 --
 pkgs/development/python-modules/qiskit-finance/default.nix      | 2 --
 .../development/python-modules/qiskit-ibmq-provider/default.nix | 2 --
 pkgs/development/python-modules/qiskit-ignis/default.nix        | 2 --
 .../python-modules/qiskit-machine-learning/default.nix          | 2 --
 pkgs/development/python-modules/qiskit-nature/default.nix       | 2 --
 pkgs/development/python-modules/qiskit-optimization/default.nix | 2 --
 pkgs/development/python-modules/qiskit/default.nix              | 2 --
 pkgs/development/python-modules/qualysclient/default.nix        | 2 --
 pkgs/development/python-modules/quandl/default.nix              | 2 --
 pkgs/development/python-modules/quantiphy-eval/default.nix      | 2 --
 pkgs/development/python-modules/radiotherm/default.nix          | 1 -
 pkgs/development/python-modules/rangeparser/default.nix         | 2 --
 pkgs/development/python-modules/rapidgzip/default.nix           | 2 --
 pkgs/development/python-modules/rarfile/default.nix             | 2 --
 pkgs/development/python-modules/ratarmount/default.nix          | 2 --
 pkgs/development/python-modules/readmdict/default.nix           | 2 --
 pkgs/development/python-modules/redshift-connector/default.nix  | 2 --
 pkgs/development/python-modules/regex/default.nix               | 2 --
 .../python-modules/repoze-sphinx-autointerface/default.nix      | 2 --
 pkgs/development/python-modules/requests-kerberos/default.nix   | 2 --
 pkgs/development/python-modules/ripe-atlas-cousteau/default.nix | 2 --
 pkgs/development/python-modules/riscof/default.nix              | 2 --
 pkgs/development/python-modules/rki-covid-parser/default.nix    | 2 --
 pkgs/development/python-modules/rpcq/default.nix                | 2 --
 pkgs/development/python-modules/rsa/default.nix                 | 2 --
 pkgs/development/python-modules/ruyaml/default.nix              | 2 --
 pkgs/development/python-modules/rx/default.nix                  | 2 --
 pkgs/development/python-modules/sacn/default.nix                | 2 --
 pkgs/development/python-modules/satel-integra/default.nix       | 2 --
 pkgs/development/python-modules/schema/default.nix              | 2 --
 pkgs/development/python-modules/seasonal/default.nix            | 2 --
 pkgs/development/python-modules/sendgrid/default.nix            | 2 --
 pkgs/development/python-modules/sepaxml/default.nix             | 2 --
 pkgs/development/python-modules/setproctitle/default.nix        | 2 --
 pkgs/development/python-modules/setupmeta/default.nix           | 2 --
 pkgs/development/python-modules/setuptools-rust/default.nix     | 2 --
 pkgs/development/python-modules/simple-di/default.nix           | 2 --
 pkgs/development/python-modules/simplehound/default.nix         | 1 -
 pkgs/development/python-modules/siosocks/default.nix            | 2 --
 pkgs/development/python-modules/sly/default.nix                 | 2 --
 pkgs/development/python-modules/smart-meter-texas/default.nix   | 2 --
 pkgs/development/python-modules/smbus2/default.nix              | 2 --
 pkgs/development/python-modules/soco/default.nix                | 2 --
 pkgs/development/python-modules/solo-python/default.nix         | 2 --
 pkgs/development/python-modules/spacy/lookups-data.nix          | 2 --
 pkgs/development/python-modules/sphinx-jinja/default.nix        | 2 --
 pkgs/development/python-modules/srsly/default.nix               | 2 --
 pkgs/development/python-modules/staticjinja/default.nix         | 2 --
 pkgs/development/python-modules/streaming-form-data/default.nix | 1 -
 pkgs/development/python-modules/streamlabswater/default.nix     | 2 --
 pkgs/development/python-modules/subunit/default.nix             | 2 --
 pkgs/development/python-modules/sunwatcher/default.nix          | 2 --
 pkgs/development/python-modules/svgwrite/default.nix            | 1 -
 pkgs/development/python-modules/swspotify/default.nix           | 2 --
 pkgs/development/python-modules/takethetime/default.nix         | 2 --
 pkgs/development/python-modules/tcxreader/default.nix           | 2 --
 pkgs/development/python-modules/tenacity/default.nix            | 2 --
 .../python-modules/tensorboard-data-server/default.nix          | 1 -
 pkgs/development/python-modules/testbook/default.nix            | 2 --
 pkgs/development/python-modules/tgcrypto/default.nix            | 2 --
 pkgs/development/python-modules/threadpoolctl/default.nix       | 1 -
 pkgs/development/python-modules/thriftpy2/default.nix           | 2 --
 pkgs/development/python-modules/tidyexc/default.nix             | 2 --
 pkgs/development/python-modules/timeslot/default.nix            | 2 --
 pkgs/development/python-modules/timetagger/default.nix          | 2 --
 pkgs/development/python-modules/torpy/default.nix               | 2 --
 pkgs/development/python-modules/traits/default.nix              | 2 --
 pkgs/development/python-modules/trectools/default.nix           | 2 --
 pkgs/development/python-modules/tuya-iot-py-sdk/default.nix     | 2 --
 pkgs/development/python-modules/twinkly-client/default.nix      | 2 --
 pkgs/development/python-modules/twisted/default.nix             | 2 --
 pkgs/development/python-modules/ubelt/default.nix               | 2 --
 pkgs/development/python-modules/ukkonen/default.nix             | 2 --
 .../python-modules/uonet-request-signer-hebe/default.nix        | 2 --
 pkgs/development/python-modules/uritemplate/default.nix         | 2 --
 pkgs/development/python-modules/us/default.nix                  | 2 --
 pkgs/development/python-modules/vulcan-api/default.nix          | 2 --
 pkgs/development/python-modules/webtest/default.nix             | 2 --
 pkgs/development/python-modules/webthing/default.nix            | 2 --
 pkgs/development/python-modules/wiffi/default.nix               | 2 --
 pkgs/development/python-modules/withings-api/default.nix        | 2 --
 pkgs/development/python-modules/xdis/default.nix                | 2 --
 pkgs/development/python-modules/yamale/default.nix              | 2 --
 .../python-modules/youtube-search-python/default.nix            | 2 --
 pkgs/development/python-modules/zeep/default.nix                | 2 --
 pkgs/development/python-modules/zict/default.nix                | 2 --
 pkgs/servers/mail/mailman/package.nix                           | 2 --
 pkgs/servers/monitoring/alerta/client.nix                       | 2 --
 .../tools/filesystems/ceph/old-python-packages/cryptography.nix | 1 -
 pkgs/tools/networking/apc-temp-fetch/default.nix                | 2 --
 381 files changed, 689 deletions(-)

diff --git a/pkgs/by-name/go/gorilla-cli/package.nix b/pkgs/by-name/go/gorilla-cli/package.nix
index a98bb8b3a52f..ff9a76741ca9 100644
--- a/pkgs/by-name/go/gorilla-cli/package.nix
+++ b/pkgs/by-name/go/gorilla-cli/package.nix
@@ -17,8 +17,6 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-3h3QtBDKswTDL7zNM2C4VWiGCqknm/bxhP9sw4ieIcQ=";
   };
 
-  disabled = python3.pythonOlder "3.6";
-
   build-system = with python3.pkgs; [
     setuptools
   ];
diff --git a/pkgs/by-name/ni/nimbo/package.nix b/pkgs/by-name/ni/nimbo/package.nix
index b7bca401305c..128468a4d770 100644
--- a/pkgs/by-name/ni/nimbo/package.nix
+++ b/pkgs/by-name/ni/nimbo/package.nix
@@ -10,7 +10,6 @@ python3.pkgs.buildPythonApplication rec {
   pname = "nimbo";
   version = "0.3.0";
   format = "setuptools";
-  disabled = python3.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "nimbo-sh";
diff --git a/pkgs/by-name/pw/pwgen-secure/package.nix b/pkgs/by-name/pw/pwgen-secure/package.nix
index b489f8afe028..0508e829a384 100644
--- a/pkgs/by-name/pw/pwgen-secure/package.nix
+++ b/pkgs/by-name/pw/pwgen-secure/package.nix
@@ -14,7 +14,6 @@ buildPythonApplication rec {
   pyproject = true;
 
   # it needs `secrets` which was introduced in 3.6
-  disabled = pythonOlder "3.6";
 
   # GH is newer than Pypi and contains both library *and* the actual program
   # whereas Pypi only has the library
diff --git a/pkgs/by-name/py/pylode/package.nix b/pkgs/by-name/py/pylode/package.nix
index d36e6939f145..0cfd8172c616 100644
--- a/pkgs/by-name/py/pylode/package.nix
+++ b/pkgs/by-name/py/pylode/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "2.13.3";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "RDFLib";
     repo = "pylode";
diff --git a/pkgs/by-name/sh/shot-scraper/package.nix b/pkgs/by-name/sh/shot-scraper/package.nix
index 5f3ff70cf52f..6a8673cbf36e 100644
--- a/pkgs/by-name/sh/shot-scraper/package.nix
+++ b/pkgs/by-name/sh/shot-scraper/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "1.8";
   pyproject = true;
 
-  disabled = python3.pkgs.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "shot-scraper";
diff --git a/pkgs/by-name/so/soco-cli/package.nix b/pkgs/by-name/so/soco-cli/package.nix
index 434b6a2dd167..409054594e9a 100644
--- a/pkgs/by-name/so/soco-cli/package.nix
+++ b/pkgs/by-name/so/soco-cli/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   version = "0.4.73";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "avantrec";
     repo = "soco-cli";
diff --git a/pkgs/by-name/us/usbrip/package.nix b/pkgs/by-name/us/usbrip/package.nix
index ed62cf7e9833..5328f6c69def 100644
--- a/pkgs/by-name/us/usbrip/package.nix
+++ b/pkgs/by-name/us/usbrip/package.nix
@@ -9,8 +9,6 @@ python3.pkgs.buildPythonApplication {
   version = "0-unstable-2021-07-02";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "snovvcrash";
     repo = "usbrip";
diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
index ff85fc04f267..3ccb79091949 100644
--- a/pkgs/by-name/xx/xxh/package.nix
+++ b/pkgs/by-name/xx/xxh/package.nix
@@ -9,7 +9,6 @@ python3.pkgs.buildPythonApplication rec {
   pname = "xxh";
   version = "0.8.14";
   pyproject = true;
-  disabled = python3.pkgs.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "xxh";
diff --git a/pkgs/development/python-modules/advantage-air/default.nix b/pkgs/development/python-modules/advantage-air/default.nix
index 569edb891c38..236b8bd0b8e0 100644
--- a/pkgs/development/python-modules/advantage-air/default.nix
+++ b/pkgs/development/python-modules/advantage-air/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.4.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "advantage_air";
     inherit version;
diff --git a/pkgs/development/python-modules/aioextensions/default.nix b/pkgs/development/python-modules/aioextensions/default.nix
index 34097274aa69..79d36a4f2e11 100644
--- a/pkgs/development/python-modules/aioextensions/default.nix
+++ b/pkgs/development/python-modules/aioextensions/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "aioextensions";
   version = "21.7.2261349";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index ec0b6391daa4..02bfdd620369 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "3.0.0b2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "maximdanilchenko";
     repo = "aiohttp-apispec";
diff --git a/pkgs/development/python-modules/aiohttp-basicauth/default.nix b/pkgs/development/python-modules/aiohttp-basicauth/default.nix
index 0c6d0b622ab6..7d76476ea157 100644
--- a/pkgs/development/python-modules/aiohttp-basicauth/default.nix
+++ b/pkgs/development/python-modules/aiohttp-basicauth/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "romis2012";
     repo = "aiohttp-basicauth";
diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index 7fd13e12ebbe..cb37a5fc94bf 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.0.15";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "cr0hn";
     repo = "aiohttp-swagger";
diff --git a/pkgs/development/python-modules/aiohttp-wsgi/default.nix b/pkgs/development/python-modules/aiohttp-wsgi/default.nix
index dfe6743d700f..17cb3f983f4b 100644
--- a/pkgs/development/python-modules/aiohttp-wsgi/default.nix
+++ b/pkgs/development/python-modules/aiohttp-wsgi/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "aiohttp-wsgi";
   version = "0.10.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "etianen";
diff --git a/pkgs/development/python-modules/aiomultiprocess/default.nix b/pkgs/development/python-modules/aiomultiprocess/default.nix
index dd953a8281f9..123bb928572d 100644
--- a/pkgs/development/python-modules/aiomultiprocess/default.nix
+++ b/pkgs/development/python-modules/aiomultiprocess/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "omnilib";
     repo = "aiomultiprocess";
diff --git a/pkgs/development/python-modules/aiopulse/default.nix b/pkgs/development/python-modules/aiopulse/default.nix
index 5d3527104be8..9e6f602383a6 100644
--- a/pkgs/development/python-modules/aiopulse/default.nix
+++ b/pkgs/development/python-modules/aiopulse/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-DM/zDFoTYgaW+o2YYv4bDAja5iwabIBfFJ7Yep4Fywc=";
diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
index e941d557ca43..27f5321c636f 100644
--- a/pkgs/development/python-modules/aioredis/default.nix
+++ b/pkgs/development/python-modules/aioredis/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-6qUar5k/LXH1S3BSfEQEN7plNAWIr+t4bNh8Vcic2Y4=";
diff --git a/pkgs/development/python-modules/aioserial/default.nix b/pkgs/development/python-modules/aioserial/default.nix
index d413591aaa3a..6342467a5ae4 100644
--- a/pkgs/development/python-modules/aioserial/default.nix
+++ b/pkgs/development/python-modules/aioserial/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-cCvwOw64S47y2NrFy5JeHmhdzpj3exJVabxv0rO1gig=";
diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
index 72760643dffe..65beb541aa4a 100644
--- a/pkgs/development/python-modules/aiosmtpd/default.nix
+++ b/pkgs/development/python-modules/aiosmtpd/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "1.4.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiosmtpd";
diff --git a/pkgs/development/python-modules/aiowinreg/default.nix b/pkgs/development/python-modules/aiowinreg/default.nix
index 6be789ed2cd2..b8bb447bf4c4 100644
--- a/pkgs/development/python-modules/aiowinreg/default.nix
+++ b/pkgs/development/python-modules/aiowinreg/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.0.12";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "skelsec";
     repo = "aiowinreg";
diff --git a/pkgs/development/python-modules/aioymaps/default.nix b/pkgs/development/python-modules/aioymaps/default.nix
index 8567f23ee097..252dbb0f7c8d 100644
--- a/pkgs/development/python-modules/aioymaps/default.nix
+++ b/pkgs/development/python-modules/aioymaps/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-tEl2tX/mB8uYTYj1YFDs/2sPXiv6897jCEmsFCWBXYg=";
diff --git a/pkgs/development/python-modules/airtouch4pyapi/default.nix b/pkgs/development/python-modules/airtouch4pyapi/default.nix
index bbaf53718ad1..108f92e2ce5b 100644
--- a/pkgs/development/python-modules/airtouch4pyapi/default.nix
+++ b/pkgs/development/python-modules/airtouch4pyapi/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.8";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "LonePurpleWolf";
     repo = "airtouch4pyapi";
diff --git a/pkgs/development/python-modules/alembic/default.nix b/pkgs/development/python-modules/alembic/default.nix
index 3ea57cab5cea..548a39541011 100644
--- a/pkgs/development/python-modules/alembic/default.nix
+++ b/pkgs/development/python-modules/alembic/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "1.15.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HHI5G73v/M/jF+77pobLmjwHgAVHiIVBO5XDsmxXqKc=";
diff --git a/pkgs/development/python-modules/angrcli/default.nix b/pkgs/development/python-modules/angrcli/default.nix
index 20d8ab4ab5be..783e8649d7c5 100644
--- a/pkgs/development/python-modules/angrcli/default.nix
+++ b/pkgs/development/python-modules/angrcli/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "fmagin";
     repo = "angr-cli";
diff --git a/pkgs/development/python-modules/angrop/default.nix b/pkgs/development/python-modules/angrop/default.nix
index d65d3060a0cb..f964a2763020 100644
--- a/pkgs/development/python-modules/angrop/default.nix
+++ b/pkgs/development/python-modules/angrop/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "9.2.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "angr";
     repo = "angrop";
diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
index 9ca0f8fefd12..3c28b1b3b1a1 100644
--- a/pkgs/development/python-modules/ansible-pylibssh/default.nix
+++ b/pkgs/development/python-modules/ansible-pylibssh/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.2.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-dT5XDc3OtquONi6RzA1Zk77ryT0oe4gXjbVVCfZCOrU=";
diff --git a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
index 2c446ac30517..f90830860984 100644
--- a/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
+++ b/pkgs/development/python-modules/antlr4-python3-runtime/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
 
   format = "pyproject";
 
-  disabled = python.pythonOlder "3.6";
-
   sourceRoot = "${src.name}/runtime/Python3";
 
   nativeBuildInputs = [ setuptools ];
diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
index 9e74566eed8d..6481d5695a8f 100644
--- a/pkgs/development/python-modules/aria2p/default.nix
+++ b/pkgs/development/python-modules/aria2p/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   version = "0.12.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pawamoy";
     repo = "aria2p";
diff --git a/pkgs/development/python-modules/asks/default.nix b/pkgs/development/python-modules/asks/default.nix
index 1bab5a583c1a..4501fffe238d 100644
--- a/pkgs/development/python-modules/asks/default.nix
+++ b/pkgs/development/python-modules/asks/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   pname = "asks";
   version = "3.0.0";
 
-  disabled = pythonOlder "3.6";
-
   format = "setuptools";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/asmog/default.nix b/pkgs/development/python-modules/asmog/default.nix
index 39e77a2a15ba..cf63fcd6f764 100644
--- a/pkgs/development/python-modules/asmog/default.nix
+++ b/pkgs/development/python-modules/asmog/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "14b8hdxcks6qyrqpp4mm77fvzznbskqn7fw9qgwgcqx81pg45iwk";
diff --git a/pkgs/development/python-modules/async-dns/default.nix b/pkgs/development/python-modules/async-dns/default.nix
index cbc8f15ed210..6425e4a70529 100644
--- a/pkgs/development/python-modules/async-dns/default.nix
+++ b/pkgs/development/python-modules/async-dns/default.nix
@@ -10,7 +10,6 @@
 buildPythonPackage rec {
   pname = "async-dns";
   version = "2.0.0";
-  disabled = pythonOlder "3.6";
   format = "pyproject";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/async-timeout/default.nix b/pkgs/development/python-modules/async-timeout/default.nix
index 099fa522dd29..940a56e0700c 100644
--- a/pkgs/development/python-modules/async-timeout/default.nix
+++ b/pkgs/development/python-modules/async-timeout/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "5.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "async-timeout";
diff --git a/pkgs/development/python-modules/asynccmd/default.nix b/pkgs/development/python-modules/asynccmd/default.nix
index 1c19098cd4dd..d46191070876 100644
--- a/pkgs/development/python-modules/asynccmd/default.nix
+++ b/pkgs/development/python-modules/asynccmd/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "valentinmk";
     repo = "asynccmd";
diff --git a/pkgs/development/python-modules/asyncio-throttle/default.nix b/pkgs/development/python-modules/asyncio-throttle/default.nix
index af543d5df11c..bad035f71dc0 100644
--- a/pkgs/development/python-modules/asyncio-throttle/default.nix
+++ b/pkgs/development/python-modules/asyncio-throttle/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "asyncio-throttle";
   version = "1.0.2";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "hallazzang";
diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index adc123e7e013..e23b1b63b7f3 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "2.20.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-AgtuOEsjKO+Gg5CK2Oc96ewrm2L9lkVx6pV7uphBKYM=";
diff --git a/pkgs/development/python-modules/auroranoaa/default.nix b/pkgs/development/python-modules/auroranoaa/default.nix
index 07b162cd32d8..ca03b254b668 100644
--- a/pkgs/development/python-modules/auroranoaa/default.nix
+++ b/pkgs/development/python-modules/auroranoaa/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.0.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "djtimca";
     repo = "aurora-api";
diff --git a/pkgs/development/python-modules/azure-batch/default.nix b/pkgs/development/python-modules/azure-batch/default.nix
index 3caa3c69de87..9d1a2a5834a2 100644
--- a/pkgs/development/python-modules/azure-batch/default.nix
+++ b/pkgs/development/python-modules/azure-batch/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "14.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-x5Jn1sPT/hShakIqtbv6vL1o7QtYtrvN+gyDRcTHhTI=";
diff --git a/pkgs/development/python-modules/azure-keyvault/default.nix b/pkgs/development/python-modules/azure-keyvault/default.nix
index 8b6a3524a04c..9ef49e6ca26c 100644
--- a/pkgs/development/python-modules/azure-keyvault/default.nix
+++ b/pkgs/development/python-modules/azure-keyvault/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "4.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
diff --git a/pkgs/development/python-modules/azure-mgmt-media/default.nix b/pkgs/development/python-modules/azure-mgmt-media/default.nix
index 473fbf070079..2b8b1d44591b 100644
--- a/pkgs/development/python-modules/azure-mgmt-media/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-media/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "10.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
diff --git a/pkgs/development/python-modules/azure-mgmt-msi/default.nix b/pkgs/development/python-modules/azure-mgmt-msi/default.nix
index 5c2fb8aeb572..f398e889a51b 100644
--- a/pkgs/development/python-modules/azure-mgmt-msi/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-msi/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   pname = "azure-mgmt-msi";
   version = "7.0.0";
 
-  disabled = pythonOlder "3.6";
-
   format = "setuptools";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 41f3717c6516..7f38ac42ab7a 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage {
   version = "0.9.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "varunagrawal";
     repo = "bbox";
diff --git a/pkgs/development/python-modules/bc-python-hcl2/default.nix b/pkgs/development/python-modules/bc-python-hcl2/default.nix
index 506352b25d32..58c5c8758b48 100644
--- a/pkgs/development/python-modules/bc-python-hcl2/default.nix
+++ b/pkgs/development/python-modules/bc-python-hcl2/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rI/1n7m9Q36im4mn18UH/QoelXhFuumurGnyiSuNaB4=";
diff --git a/pkgs/development/python-modules/bcrypt/3.nix b/pkgs/development/python-modules/bcrypt/3.nix
index 127dc70b136d..a1f2b0f99576 100644
--- a/pkgs/development/python-modules/bcrypt/3.nix
+++ b/pkgs/development/python-modules/bcrypt/3.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "3.2.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-QzxBDCF3BXcF2iqfLNAd0VdJOyp6wUyFk6FrPatra/s=";
diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index adf6a65b4565..967720b42b62 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "4.3.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Oj/SIEF4ttKtzwnLT2Qm/+9UdiV3p8m1TBWQCMsojBg=";
diff --git a/pkgs/development/python-modules/bitvavo-aio/default.nix b/pkgs/development/python-modules/bitvavo-aio/default.nix
index f8eb0cd49734..21212935048d 100644
--- a/pkgs/development/python-modules/bitvavo-aio/default.nix
+++ b/pkgs/development/python-modules/bitvavo-aio/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "bitvavo-aio";
   version = "1.0.3";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
index 307aaf38d5d0..795666074db1 100644
--- a/pkgs/development/python-modules/black-macchiato/default.nix
+++ b/pkgs/development/python-modules/black-macchiato/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "wbolster";
     repo = "black-macchiato";
diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
index d3a7b7213d6b..69e0c464f5eb 100644
--- a/pkgs/development/python-modules/block-io/default.nix
+++ b/pkgs/development/python-modules/block-io/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.0.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-M7czfpagXqoWWSu4enB3Z2hc2GtAaskI6cnJzJdpC8I=";
diff --git a/pkgs/development/python-modules/boilerpy3/default.nix b/pkgs/development/python-modules/boilerpy3/default.nix
index 7c2e5027474c..e7921ffa8a09 100644
--- a/pkgs/development/python-modules/boilerpy3/default.nix
+++ b/pkgs/development/python-modules/boilerpy3/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage {
   inherit pname version;
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jmriebold";
     repo = "BoilerPy3";
diff --git a/pkgs/development/python-modules/borb/default.nix b/pkgs/development/python-modules/borb/default.nix
index 111671d8699d..15d7d75e20b4 100644
--- a/pkgs/development/python-modules/borb/default.nix
+++ b/pkgs/development/python-modules/borb/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "2.1.25";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jorisschellekens";
     repo = "borb";
diff --git a/pkgs/development/python-modules/bqscales/default.nix b/pkgs/development/python-modules/bqscales/default.nix
index 2f1a0b0241d0..144673e249ea 100644
--- a/pkgs/development/python-modules/bqscales/default.nix
+++ b/pkgs/development/python-modules/bqscales/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "bqscales";
   version = "0.3.3";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/bravia-tv/default.nix b/pkgs/development/python-modules/bravia-tv/default.nix
index 9339066299a3..e71a805290ee 100644
--- a/pkgs/development/python-modules/bravia-tv/default.nix
+++ b/pkgs/development/python-modules/bravia-tv/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "bravia-tv";
   version = "1.0.11";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "dcnielsen90";
diff --git a/pkgs/development/python-modules/brelpy/default.nix b/pkgs/development/python-modules/brelpy/default.nix
index b5edbe1e1aef..2fd52d9e5a20 100644
--- a/pkgs/development/python-modules/brelpy/default.nix
+++ b/pkgs/development/python-modules/brelpy/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-MYWSKYd7emHZfY+W/UweQtTg62GSUMybpecL9BR8dhg=";
diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 6510ce721f6c..54e097b51ace 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -27,7 +27,6 @@ buildPythonPackage rec {
   pname = "bugwarrior";
   version = "1.8.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
index 4c589259b91e..9607d0471726 100644
--- a/pkgs/development/python-modules/bump2version/default.nix
+++ b/pkgs/development/python-modules/bump2version/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "c4urself";
     repo = "bump2version";
diff --git a/pkgs/development/python-modules/bytecode/default.nix b/pkgs/development/python-modules/bytecode/default.nix
index f5d0475a204b..af243f1dd911 100644
--- a/pkgs/development/python-modules/bytecode/default.nix
+++ b/pkgs/development/python-modules/bytecode/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "bytecode";
   version = "0.16.2";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "vstinner";
diff --git a/pkgs/development/python-modules/cachelib/default.nix b/pkgs/development/python-modules/cachelib/default.nix
index 3da6feb67683..835f02819351 100644
--- a/pkgs/development/python-modules/cachelib/default.nix
+++ b/pkgs/development/python-modules/cachelib/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "cachelib";
   version = "0.13.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "pallets";
diff --git a/pkgs/development/python-modules/cachey/default.nix b/pkgs/development/python-modules/cachey/default.nix
index 94301f1dfee7..47791ebcf5e9 100644
--- a/pkgs/development/python-modules/cachey/default.nix
+++ b/pkgs/development/python-modules/cachey/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "cachey";
   version = "0.2.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
   src = fetchFromGitHub {
     owner = "dask";
     repo = "cachey";
diff --git a/pkgs/development/python-modules/certbot-dns-ovh/default.nix b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
index 82132011ddb9..19263ddc0484 100644
--- a/pkgs/development/python-modules/certbot-dns-ovh/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pyproject = true;
 
   inherit (certbot) src version;
-  disabled = pythonOlder "3.6";
 
   sourceRoot = "${src.name}/certbot-dns-ovh";
 
diff --git a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
index a3f483eff601..698882bd4c9d 100644
--- a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   format = "setuptools";
 
   inherit (certbot) src version;
-  disabled = pythonOlder "3.6";
 
   sourceRoot = "${src.name}/certbot-dns-rfc2136";
 
diff --git a/pkgs/development/python-modules/certbot-dns-route53/default.nix b/pkgs/development/python-modules/certbot-dns-route53/default.nix
index bf05e23a8dc6..65b83863678a 100644
--- a/pkgs/development/python-modules/certbot-dns-route53/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-route53/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pyproject = true;
 
   inherit (certbot) src version;
-  disabled = pythonOlder "3.6";
 
   sourceRoot = "${src.name}/certbot-dns-route53";
 
diff --git a/pkgs/development/python-modules/chardet/default.nix b/pkgs/development/python-modules/chardet/default.nix
index de5aa8adab55..420c1a250bc5 100644
--- a/pkgs/development/python-modules/chardet/default.nix
+++ b/pkgs/development/python-modules/chardet/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "chardet";
   version = "5.2.0";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
index ae54695e8a54..f713c2b372fa 100644
--- a/pkgs/development/python-modules/checksumdir/default.nix
+++ b/pkgs/development/python-modules/checksumdir/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "to-mc";
     repo = "checksumdir";
diff --git a/pkgs/development/python-modules/ckcc-protocol/default.nix b/pkgs/development/python-modules/ckcc-protocol/default.nix
index a8563a9ce085..9ba7bf948dfb 100644
--- a/pkgs/development/python-modules/ckcc-protocol/default.nix
+++ b/pkgs/development/python-modules/ckcc-protocol/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-zZPU0+MwjqRYCqa+W0YTqCZv2WsMwa9R5xaN7ye77OU=";
diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index 9655cd190758..b4a247b66e34 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "cli_helpers";
     inherit version;
diff --git a/pkgs/development/python-modules/cloudpickle/default.nix b/pkgs/development/python-modules/cloudpickle/default.nix
index ff5bad75b7dd..29a5ff5c17e6 100644
--- a/pkgs/development/python-modules/cloudpickle/default.nix
+++ b/pkgs/development/python-modules/cloudpickle/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "3.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "cloudpipe";
     repo = "cloudpickle";
diff --git a/pkgs/development/python-modules/cmarkgfm/default.nix b/pkgs/development/python-modules/cmarkgfm/default.nix
index 1b62e8af7d62..1570788ad218 100644
--- a/pkgs/development/python-modules/cmarkgfm/default.nix
+++ b/pkgs/development/python-modules/cmarkgfm/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2024.11.20";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-XdAc9hl1qKVyE83vXthw6TYDLxP+k9YN32Wf+5z3PGo=";
diff --git a/pkgs/development/python-modules/cobs/default.nix b/pkgs/development/python-modules/cobs/default.nix
index 306bc54e4119..f1eca18680fd 100644
--- a/pkgs/development/python-modules/cobs/default.nix
+++ b/pkgs/development/python-modules/cobs/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   version = "1.2.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-291eMhEdcnhvg9DCaSFdzWrGKbGsGWLGh4Ih87LKmNo=";
diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index 98bc1d47d66e..0b8d702a3543 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.10.70";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "construct";
     repo = "construct";
diff --git a/pkgs/development/python-modules/container-inspector/default.nix b/pkgs/development/python-modules/container-inspector/default.nix
index eb31de01684e..1d0bc8af1ce4 100644
--- a/pkgs/development/python-modules/container-inspector/default.nix
+++ b/pkgs/development/python-modules/container-inspector/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "33.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "container-inspector";
diff --git a/pkgs/development/python-modules/contextlib2/default.nix b/pkgs/development/python-modules/contextlib2/default.nix
index 01edc594a594..84264b757f41 100644
--- a/pkgs/development/python-modules/contextlib2/default.nix
+++ b/pkgs/development/python-modules/contextlib2/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage {
   version = "21.6.0-unstable-2024-05-23";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "contextlib2";
diff --git a/pkgs/development/python-modules/crashtest/default.nix b/pkgs/development/python-modules/crashtest/default.nix
index 9b0284774cf5..bd1339b54409 100644
--- a/pkgs/development/python-modules/crashtest/default.nix
+++ b/pkgs/development/python-modules/crashtest/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage rec {
   pname = "crashtest";
   version = "0.4.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/csaf-tool/default.nix b/pkgs/development/python-modules/csaf-tool/default.nix
index bfb547ea5e8f..7612bbe93334 100644
--- a/pkgs/development/python-modules/csaf-tool/default.nix
+++ b/pkgs/development/python-modules/csaf-tool/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "anthonyharrison";
     repo = "csaf";
diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 161a6769da79..d9d00cfad279 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.11.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "cldf";
     repo = "csvw";
diff --git a/pkgs/development/python-modules/dacite/default.nix b/pkgs/development/python-modules/dacite/default.nix
index ffc7deb5fe34..9330ecd757c9 100644
--- a/pkgs/development/python-modules/dacite/default.nix
+++ b/pkgs/development/python-modules/dacite/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.9.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "konradhalas";
     repo = "dacite";
diff --git a/pkgs/development/python-modules/darkdetect/default.nix b/pkgs/development/python-modules/darkdetect/default.nix
index c51f22fb368d..d7c3f0fefebc 100644
--- a/pkgs/development/python-modules/darkdetect/default.nix
+++ b/pkgs/development/python-modules/darkdetect/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "albertosottile";
     repo = "darkdetect";
diff --git a/pkgs/development/python-modules/dask-mpi/default.nix b/pkgs/development/python-modules/dask-mpi/default.nix
index f51dccdc0377..12dbe92b8dad 100644
--- a/pkgs/development/python-modules/dask-mpi/default.nix
+++ b/pkgs/development/python-modules/dask-mpi/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2022.4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-CgTx19NaBs3/UGWTMw1EFOokLJFySYzhkfV0LqxJnhc=";
diff --git a/pkgs/development/python-modules/datasette-template-sql/default.nix b/pkgs/development/python-modules/datasette-template-sql/default.nix
index cdc245458b43..677980c14b9c 100644
--- a/pkgs/development/python-modules/datasette-template-sql/default.nix
+++ b/pkgs/development/python-modules/datasette-template-sql/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "datasette-template-sql";
diff --git a/pkgs/development/python-modules/dbutils/default.nix b/pkgs/development/python-modules/dbutils/default.nix
index 2995db09d4a6..a8008bbd33c6 100644
--- a/pkgs/development/python-modules/dbutils/default.nix
+++ b/pkgs/development/python-modules/dbutils/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "3.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit version;
     pname = "DBUtils";
diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
index 48228fcace34..4ae2d536e2ec 100644
--- a/pkgs/development/python-modules/deezer-py/default.nix
+++ b/pkgs/development/python-modules/deezer-py/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "deezer-py";
   version = "1.3.7";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/dicom-numpy/default.nix b/pkgs/development/python-modules/dicom-numpy/default.nix
index d71677bcf74e..434d50da6211 100644
--- a/pkgs/development/python-modules/dicom-numpy/default.nix
+++ b/pkgs/development/python-modules/dicom-numpy/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.6.5";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "innolitics";
     repo = "dicom-numpy";
diff --git a/pkgs/development/python-modules/dicomweb-client/default.nix b/pkgs/development/python-modules/dicomweb-client/default.nix
index 0e886d8325b0..305271dd070a 100644
--- a/pkgs/development/python-modules/dicomweb-client/default.nix
+++ b/pkgs/development/python-modules/dicomweb-client/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.59.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "ImagingDataCommons";
     repo = "dicomweb-client";
diff --git a/pkgs/development/python-modules/dipy/default.nix b/pkgs/development/python-modules/dipy/default.nix
index ef15c110c193..b5bd61209189 100644
--- a/pkgs/development/python-modules/dipy/default.nix
+++ b/pkgs/development/python-modules/dipy/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "dipy";
     repo = "dipy";
diff --git a/pkgs/development/python-modules/diskcache/default.nix b/pkgs/development/python-modules/diskcache/default.nix
index 75ea4bb1df5b..34637a3fa461 100644
--- a/pkgs/development/python-modules/diskcache/default.nix
+++ b/pkgs/development/python-modules/diskcache/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.6.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "grantjenks";
     repo = "python-diskcache";
diff --git a/pkgs/development/python-modules/django-appconf/default.nix b/pkgs/development/python-modules/django-appconf/default.nix
index 8812b5dd5333..3a14d0635d36 100644
--- a/pkgs/development/python-modules/django-appconf/default.nix
+++ b/pkgs/development/python-modules/django-appconf/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "django-compressor";
     repo = "django-appconf";
diff --git a/pkgs/development/python-modules/django-configurations/default.nix b/pkgs/development/python-modules/django-configurations/default.nix
index a7c944f98167..65d557961cd0 100644
--- a/pkgs/development/python-modules/django-configurations/default.nix
+++ b/pkgs/development/python-modules/django-configurations/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2.5.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-blCDdX4rvfm7eFBWdTa5apNRX2sXUD10ko/2KNsuDpQ=";
diff --git a/pkgs/development/python-modules/django-encrypted-model-fields/default.nix b/pkgs/development/python-modules/django-encrypted-model-fields/default.nix
index 52109a7a529b..235c96ffbea1 100644
--- a/pkgs/development/python-modules/django-encrypted-model-fields/default.nix
+++ b/pkgs/development/python-modules/django-encrypted-model-fields/default.nix
@@ -10,7 +10,6 @@
 buildPythonPackage rec {
   pname = "django-encrypted-model-fields";
   version = "0.6.5";
-  disabled = pythonOlder "3.6";
   format = "pyproject";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
index 8569e756d5ee..23477fdc3acf 100644
--- a/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
+++ b/pkgs/development/python-modules/django-graphiql-debug-toolbar/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
   pname = "django-graphiql-debug-toolbar";
   version = "0.2.0";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "flavors";
diff --git a/pkgs/development/python-modules/django-json-widget/default.nix b/pkgs/development/python-modules/django-json-widget/default.nix
index 0d9d692ab718..c2f8bd40b4e8 100644
--- a/pkgs/development/python-modules/django-json-widget/default.nix
+++ b/pkgs/development/python-modules/django-json-widget/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jmrivas86";
     repo = "django-json-widget";
diff --git a/pkgs/development/python-modules/django-redis/default.nix b/pkgs/development/python-modules/django-redis/default.nix
index c50ecf553d7f..85802ec15870 100644
--- a/pkgs/development/python-modules/django-redis/default.nix
+++ b/pkgs/development/python-modules/django-redis/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "6.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "django-redis";
diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index f9f30317a35d..448281e01979 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage rec {
   pname = "djangorestframework";
   version = "3.16.0";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "encode";
diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
index 6bdadfac010d..a916511b1b18 100644
--- a/pkgs/development/python-modules/dtw-python/default.nix
+++ b/pkgs/development/python-modules/dtw-python/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "1.5.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "DynamicTimeWarping";
     repo = "dtw-python";
diff --git a/pkgs/development/python-modules/dufte/default.nix b/pkgs/development/python-modules/dufte/default.nix
index 28ea2f8c420c..ff68afb71f62 100644
--- a/pkgs/development/python-modules/dufte/default.nix
+++ b/pkgs/development/python-modules/dufte/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "dufte";
   version = "0.2.29";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "nschloe";
diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
index 8f72d8c974b7..5459ed0151b0 100644
--- a/pkgs/development/python-modules/dwdwfsapi/default.nix
+++ b/pkgs/development/python-modules/dwdwfsapi/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-7dIVD+4MiYtsjAM5j67MlbiUN2Q5DpK6bUU0ZuHN2rk=";
diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index a391fe073081..0cc7fcfec7b1 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "22.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "AdaCore";
     repo = "e3-core";
diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index 71bdcd1b40a4..96d4171fcaa4 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.10.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "glue-viz";
     repo = "echo";
diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
index 5a16cd6e023f..dab562095c49 100644
--- a/pkgs/development/python-modules/edlib/default.nix
+++ b/pkgs/development/python-modules/edlib/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage {
   version = "1.3.9";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   sourceRoot = "${edlib.src.name}/bindings/python";
 
   preBuild = ''
diff --git a/pkgs/development/python-modules/entrance/default.nix b/pkgs/development/python-modules/entrance/default.nix
index 2ce586482682..737eb7a17943 100644
--- a/pkgs/development/python-modules/entrance/default.nix
+++ b/pkgs/development/python-modules/entrance/default.nix
@@ -45,7 +45,6 @@ buildPythonPackage rec {
   };
 
   # The versions of `sanic` and `websockets` in nixpkgs only support 3.6 or later
-  disabled = pythonOlder "3.6";
 
   # No useful tests
   doCheck = false;
diff --git a/pkgs/development/python-modules/entrypoints/default.nix b/pkgs/development/python-modules/entrypoints/default.nix
index 5277106f01d2..f38a07f08d00 100644
--- a/pkgs/development/python-modules/entrypoints/default.nix
+++ b/pkgs/development/python-modules/entrypoints/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-twbt2qkhihnrzWe1aBjwW7J1ibHKno15e3Sv+tTMrNQ=";
diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index 2782506bee3b..618a9347add2 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.1.14";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uofpVYCb0zMYqhMxT/TfkLQku0VWdBwtzJDHoovIfd0=";
diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
index 3a2c00137820..b00d50f32a68 100644
--- a/pkgs/development/python-modules/expandvars/default.nix
+++ b/pkgs/development/python-modules/expandvars/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-8EBwuCYCZBhfgRQs2F5d+c7vcinoNsWEQwLEzPoAww0=";
diff --git a/pkgs/development/python-modules/faadelays/default.nix b/pkgs/development/python-modules/faadelays/default.nix
index a0d13daecdca..475ba1afd0eb 100644
--- a/pkgs/development/python-modules/faadelays/default.nix
+++ b/pkgs/development/python-modules/faadelays/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2023.9.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ngMFd+BE3hKeaeGEX4xHpzDIrtGFDsSwxBbrc4ZMFas=";
diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
index 9fbbaccbc289..caf2e38f8508 100644
--- a/pkgs/development/python-modules/fastavro/default.nix
+++ b/pkgs/development/python-modules/fastavro/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "1.11.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "fastavro";
     repo = "fastavro";
diff --git a/pkgs/development/python-modules/fastdownload/default.nix b/pkgs/development/python-modules/fastdownload/default.nix
index 363230edcf81..9f4e2569980f 100644
--- a/pkgs/development/python-modules/fastdownload/default.nix
+++ b/pkgs/development/python-modules/fastdownload/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "fastdownload";
   version = "0.0.7";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/fastprogress/default.nix b/pkgs/development/python-modules/fastprogress/default.nix
index 576a9784a055..d4d4b077e7c4 100644
--- a/pkgs/development/python-modules/fastprogress/default.nix
+++ b/pkgs/development/python-modules/fastprogress/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "fastprogress";
   version = "1.0.3";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/feedgenerator/default.nix b/pkgs/development/python-modules/feedgenerator/default.nix
index 725150b18fb6..69e9c80acfd0 100644
--- a/pkgs/development/python-modules/feedgenerator/default.nix
+++ b/pkgs/development/python-modules/feedgenerator/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "feedgenerator";
   version = "2.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 0d2035d6c719..e2914345876c 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "6.0.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ydBAe2TG8qBl0OuyksKzXAEFDMDcM3V0Yaqr3ExBhNU=";
diff --git a/pkgs/development/python-modules/filebrowser-safe/default.nix b/pkgs/development/python-modules/filebrowser-safe/default.nix
index 6e9d84b1763e..f8f6f31f0350 100644
--- a/pkgs/development/python-modules/filebrowser-safe/default.nix
+++ b/pkgs/development/python-modules/filebrowser-safe/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "filebrowser_safe";
     inherit version;
diff --git a/pkgs/development/python-modules/flake8-length/default.nix b/pkgs/development/python-modules/flake8-length/default.nix
index 0f3e20073876..73653297bc3b 100644
--- a/pkgs/development/python-modules/flake8-length/default.nix
+++ b/pkgs/development/python-modules/flake8-length/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.3.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Dr1hTCU2G1STczXJsUPMGFYs1NpIAk1I95vxXsRTtRA=";
diff --git a/pkgs/development/python-modules/flask-api/default.nix b/pkgs/development/python-modules/flask-api/default.nix
index 0f50244b6fc6..7e7d68e8469b 100644
--- a/pkgs/development/python-modules/flask-api/default.nix
+++ b/pkgs/development/python-modules/flask-api/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "flask-api";
     repo = "flask-api";
diff --git a/pkgs/development/python-modules/flask-dramatiq/default.nix b/pkgs/development/python-modules/flask-dramatiq/default.nix
index 1be6b757ec38..49c52f20eab2 100644
--- a/pkgs/development/python-modules/flask-dramatiq/default.nix
+++ b/pkgs/development/python-modules/flask-dramatiq/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage {
   version = "0.6.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitLab {
     owner = "bersace";
     repo = "flask-dramatiq";
diff --git a/pkgs/development/python-modules/flask-sock/default.nix b/pkgs/development/python-modules/flask-sock/default.nix
index 6270e17762c8..834c3c198d90 100644
--- a/pkgs/development/python-modules/flask-sock/default.nix
+++ b/pkgs/development/python-modules/flask-sock/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "flask-sock";
diff --git a/pkgs/development/python-modules/flask-socketio/default.nix b/pkgs/development/python-modules/flask-socketio/default.nix
index e1f2d3f66017..034998e3ad37 100644
--- a/pkgs/development/python-modules/flask-socketio/default.nix
+++ b/pkgs/development/python-modules/flask-socketio/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.5.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "miguelgrinberg";
     repo = "Flask-SocketIO";
diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
index 7695f2cd1972..f8c070309687 100644
--- a/pkgs/development/python-modules/flexmock/default.nix
+++ b/pkgs/development/python-modules/flexmock/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.12.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Q1xmHDs1R3V165FQQooc/Xxiy5kqp4h1Z8M1euvJrKE=";
diff --git a/pkgs/development/python-modules/flowlogs-reader/default.nix b/pkgs/development/python-modules/flowlogs-reader/default.nix
index b74212f95f63..297945fb9a8a 100644
--- a/pkgs/development/python-modules/flowlogs-reader/default.nix
+++ b/pkgs/development/python-modules/flowlogs-reader/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "5.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "obsrvbl";
     repo = "flowlogs-reader";
diff --git a/pkgs/development/python-modules/formbox/default.nix b/pkgs/development/python-modules/formbox/default.nix
index a67216ebf30f..670b6e589ad6 100644
--- a/pkgs/development/python-modules/formbox/default.nix
+++ b/pkgs/development/python-modules/formbox/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "formbox";
   version = "1.0.0";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchzip {
     url = "https://trong.loang.net/~cnx/formbox/snapshot/formbox-${version}.tar.gz";
diff --git a/pkgs/development/python-modules/frozendict/default.nix b/pkgs/development/python-modules/frozendict/default.nix
index 7fe6bf02311c..c0636761c6dc 100644
--- a/pkgs/development/python-modules/frozendict/default.nix
+++ b/pkgs/development/python-modules/frozendict/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.4.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Marco-Sulla";
     repo = "python-frozendict";
diff --git a/pkgs/development/python-modules/ftputil/default.nix b/pkgs/development/python-modules/ftputil/default.nix
index 01ec0e9d616a..f538f5885296 100644
--- a/pkgs/development/python-modules/ftputil/default.nix
+++ b/pkgs/development/python-modules/ftputil/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "5.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-6eYtP9MH75xS5Dsz/ZJ1n8lMBNi1F4+F9kGxg5BtQ1M=";
diff --git a/pkgs/development/python-modules/funcparserlib/default.nix b/pkgs/development/python-modules/funcparserlib/default.nix
index 4273647c5aba..34b904e1aafd 100644
--- a/pkgs/development/python-modules/funcparserlib/default.nix
+++ b/pkgs/development/python-modules/funcparserlib/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "vlasovskikh";
     repo = "funcparserlib";
diff --git a/pkgs/development/python-modules/gcsa/default.nix b/pkgs/development/python-modules/gcsa/default.nix
index c487881f92b4..718780a3a728 100644
--- a/pkgs/development/python-modules/gcsa/default.nix
+++ b/pkgs/development/python-modules/gcsa/default.nix
@@ -17,7 +17,6 @@ buildPythonPackage rec {
   pname = "gcsa";
   version = "2.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "kuzmoyev";
diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 01c3a58f6fb4..963ee9f7481e 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "5.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-kK+LbTaH877yUfJwitAXsw1ifRFEwAQOq8TJAXqAfYY=";
diff --git a/pkgs/development/python-modules/goalzero/default.nix b/pkgs/development/python-modules/goalzero/default.nix
index 21cdfcdc594d..00417e20adeb 100644
--- a/pkgs/development/python-modules/goalzero/default.nix
+++ b/pkgs/development/python-modules/goalzero/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.2.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-h/EaEOe0zvnO5BYfcIyC3Vq8sPED6ts1IeI/GM+vm7c=";
diff --git a/pkgs/development/python-modules/gplaycli/default.nix b/pkgs/development/python-modules/gplaycli/default.nix
index 9a726833c0a7..65c9e3ff2c7b 100644
--- a/pkgs/development/python-modules/gplaycli/default.nix
+++ b/pkgs/development/python-modules/gplaycli/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "3.29";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "matlink";
     repo = "gplaycli";
diff --git a/pkgs/development/python-modules/gpxpy/default.nix b/pkgs/development/python-modules/gpxpy/default.nix
index 74cb4e096d91..000025d715f3 100644
--- a/pkgs/development/python-modules/gpxpy/default.nix
+++ b/pkgs/development/python-modules/gpxpy/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "gpxpy";
   version = "1.6.2";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "tkrajina";
diff --git a/pkgs/development/python-modules/gradient-utils/default.nix b/pkgs/development/python-modules/gradient-utils/default.nix
index 7f35f03ac290..966534869f11 100644
--- a/pkgs/development/python-modules/gradient-utils/default.nix
+++ b/pkgs/development/python-modules/gradient-utils/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Paperspace";
     repo = "gradient-utils";
diff --git a/pkgs/development/python-modules/grafanalib/default.nix b/pkgs/development/python-modules/grafanalib/default.nix
index f25dac27ce0a..264f64adab21 100644
--- a/pkgs/development/python-modules/grafanalib/default.nix
+++ b/pkgs/development/python-modules/grafanalib/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "weaveworks";
     repo = "grafanalib";
diff --git a/pkgs/development/python-modules/graphene-django/default.nix b/pkgs/development/python-modules/graphene-django/default.nix
index 87c81a0c54c9..431f1d18accc 100644
--- a/pkgs/development/python-modules/graphene-django/default.nix
+++ b/pkgs/development/python-modules/graphene-django/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "3.2.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "graphene-django";
diff --git a/pkgs/development/python-modules/graphql-core/default.nix b/pkgs/development/python-modules/graphql-core/default.nix
index fa1aa996d623..e5b2fd733ccc 100644
--- a/pkgs/development/python-modules/graphql-core/default.nix
+++ b/pkgs/development/python-modules/graphql-core/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "3.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "graphql-python";
     repo = "graphql-core";
diff --git a/pkgs/development/python-modules/graphql-server-core/default.nix b/pkgs/development/python-modules/graphql-server-core/default.nix
index c774c8c39d88..6e02b2760a33 100644
--- a/pkgs/development/python-modules/graphql-server-core/default.nix
+++ b/pkgs/development/python-modules/graphql-server-core/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "graphql-server-core";
   version = "2.0.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "graphql-python";
diff --git a/pkgs/development/python-modules/grappelli-safe/default.nix b/pkgs/development/python-modules/grappelli-safe/default.nix
index 8c7207f8a6b0..1d5fcc753672 100644
--- a/pkgs/development/python-modules/grappelli-safe/default.nix
+++ b/pkgs/development/python-modules/grappelli-safe/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   pname = "grappelli-safe";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "grappelli_safe";
     inherit version;
diff --git a/pkgs/development/python-modules/greynoise/default.nix b/pkgs/development/python-modules/greynoise/default.nix
index 716e0fc1b498..d181e7aba8d5 100644
--- a/pkgs/development/python-modules/greynoise/default.nix
+++ b/pkgs/development/python-modules/greynoise/default.nix
@@ -23,8 +23,6 @@ buildPythonPackage rec {
   version = "2.3.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "GreyNoise-Intelligence";
     repo = "pygreynoise";
diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index c003dda3cd2b..487f19477c95 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.74.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "grpcio_status";
     inherit version;
diff --git a/pkgs/development/python-modules/gssapi/default.nix b/pkgs/development/python-modules/gssapi/default.nix
index 1684577b011d..cc9be6b3b5f1 100644
--- a/pkgs/development/python-modules/gssapi/default.nix
+++ b/pkgs/development/python-modules/gssapi/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "1.9.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pythongssapi";
     repo = "python-${pname}";
diff --git a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
index 50979a36d10a..0ea6f620d3db 100644
--- a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
+++ b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-LoztiQRADMk6t+hSCttpNM+mAe2sxvWT/Cy0RIZiu0c=";
diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
index 0594cc3537a4..dc8d8bfff66a 100644
--- a/pkgs/development/python-modules/h11/default.nix
+++ b/pkgs/development/python-modules/h11/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "h11";
   version = "0.16.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/hatasmota/default.nix b/pkgs/development/python-modules/hatasmota/default.nix
index 640030b8eac2..f7cf79148452 100644
--- a/pkgs/development/python-modules/hatasmota/default.nix
+++ b/pkgs/development/python-modules/hatasmota/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "emontnemery";
     repo = "hatasmota";
diff --git a/pkgs/development/python-modules/hiredis/default.nix b/pkgs/development/python-modules/hiredis/default.nix
index a36fc0735ca3..cba825c29986 100644
--- a/pkgs/development/python-modules/hiredis/default.nix
+++ b/pkgs/development/python-modules/hiredis/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "3.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "redis";
     repo = "hiredis-py";
diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index deaaa0362269..bee19d0ab52f 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.3.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HTxdxMUlfgwjjcH+U4dwC4y5h+q4CO2z4Mc4KfHMROw=";
diff --git a/pkgs/development/python-modules/homepluscontrol/default.nix b/pkgs/development/python-modules/homepluscontrol/default.nix
index 056e26bc8f22..cc40aaa7c442 100644
--- a/pkgs/development/python-modules/homepluscontrol/default.nix
+++ b/pkgs/development/python-modules/homepluscontrol/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "homepluscontrol";
   version = "0.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "chemaaa";
diff --git a/pkgs/development/python-modules/hsluv/default.nix b/pkgs/development/python-modules/hsluv/default.nix
index 063137b74e4d..f8072d116a74 100644
--- a/pkgs/development/python-modules/hsluv/default.nix
+++ b/pkgs/development/python-modules/hsluv/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "hsluv";
   version = "5.0.4";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "hsluv";
diff --git a/pkgs/development/python-modules/hstspreload/default.nix b/pkgs/development/python-modules/hstspreload/default.nix
index 6d4111eb616d..0b7291bd205f 100644
--- a/pkgs/development/python-modules/hstspreload/default.nix
+++ b/pkgs/development/python-modules/hstspreload/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2025.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "sethmlarson";
     repo = "hstspreload";
diff --git a/pkgs/development/python-modules/hydrawiser/default.nix b/pkgs/development/python-modules/hydrawiser/default.nix
index e7c0a71a4834..d113665d7594 100644
--- a/pkgs/development/python-modules/hydrawiser/default.nix
+++ b/pkgs/development/python-modules/hydrawiser/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "hydrawiser";
   version = "0.2";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ptcryan";
diff --git a/pkgs/development/python-modules/hypothesis-auto/default.nix b/pkgs/development/python-modules/hypothesis-auto/default.nix
index 13457576cdb4..a1c6fa4ba0a9 100644
--- a/pkgs/development/python-modules/hypothesis-auto/default.nix
+++ b/pkgs/development/python-modules/hypothesis-auto/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.1.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "hypothesis_auto";
     inherit version;
diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
index c3005903d75a..139109813ef7 100644
--- a/pkgs/development/python-modules/icontract/default.nix
+++ b/pkgs/development/python-modules/icontract/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Parquery";
     repo = "icontract";
diff --git a/pkgs/development/python-modules/imaplib2/default.nix b/pkgs/development/python-modules/imaplib2/default.nix
index 5df25d7ca5ee..0b9bd1875440 100644
--- a/pkgs/development/python-modules/imaplib2/default.nix
+++ b/pkgs/development/python-modules/imaplib2/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "3.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "imaplib2";
diff --git a/pkgs/development/python-modules/iminuit/default.nix b/pkgs/development/python-modules/iminuit/default.nix
index 5b6239fe5ce4..845011cb0c32 100644
--- a/pkgs/development/python-modules/iminuit/default.nix
+++ b/pkgs/development/python-modules/iminuit/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "2.31.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-1eAE8f/YPSoHZAn79KeWkeehfJ1zlQu2NGWvMuEE3hg=";
diff --git a/pkgs/development/python-modules/importlib-resources/default.nix b/pkgs/development/python-modules/importlib-resources/default.nix
index 235699ad6554..6c13c6215721 100644
--- a/pkgs/development/python-modules/importlib-resources/default.nix
+++ b/pkgs/development/python-modules/importlib-resources/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "6.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "importlib_resources";
     inherit version;
diff --git a/pkgs/development/python-modules/indexed-bzip2/default.nix b/pkgs/development/python-modules/indexed-bzip2/default.nix
index 20205ebfc4a6..a147d2ee2c9a 100644
--- a/pkgs/development/python-modules/indexed-bzip2/default.nix
+++ b/pkgs/development/python-modules/indexed-bzip2/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.6.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-3HUiigZR91/nbOAMOuSHGcPtqkkEaj3VepyMhmKOHpI=";
diff --git a/pkgs/development/python-modules/indexed-zstd/default.nix b/pkgs/development/python-modules/indexed-zstd/default.nix
index a689a37fbbda..51db3f6891c1 100644
--- a/pkgs/development/python-modules/indexed-zstd/default.nix
+++ b/pkgs/development/python-modules/indexed-zstd/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-i3Q3j5Rh/OqxdSFbZeHEiYZN2zS9gWBYk2pifwzKOos=";
diff --git a/pkgs/development/python-modules/intensity-normalization/default.nix b/pkgs/development/python-modules/intensity-normalization/default.nix
index e0beea29d83f..fa07700382a0 100644
--- a/pkgs/development/python-modules/intensity-normalization/default.nix
+++ b/pkgs/development/python-modules/intensity-normalization/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "2.2.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "intensity_normalization";
     inherit version;
diff --git a/pkgs/development/python-modules/invisible-watermark/default.nix b/pkgs/development/python-modules/invisible-watermark/default.nix
index 00ca42d94b22..242735f603ff 100644
--- a/pkgs/development/python-modules/invisible-watermark/default.nix
+++ b/pkgs/development/python-modules/invisible-watermark/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage rec {
   pname = "invisible-watermark";
   version = "0.2.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ShieldMnt";
diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
index abf5299df53c..261f0fe6aa97 100644
--- a/pkgs/development/python-modules/invocations/default.nix
+++ b/pkgs/development/python-modules/invocations/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "3.3.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pyinvoke";
     repo = "invocations";
diff --git a/pkgs/development/python-modules/ipfshttpclient/default.nix b/pkgs/development/python-modules/ipfshttpclient/default.nix
index 06b95c8d12d9..03907b13a8dd 100644
--- a/pkgs/development/python-modules/ipfshttpclient/default.nix
+++ b/pkgs/development/python-modules/ipfshttpclient/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage rec {
   pname = "ipfshttpclient";
   version = "0.8.0a2";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ipfs-shipyard";
diff --git a/pkgs/development/python-modules/ipwhl/default.nix b/pkgs/development/python-modules/ipwhl/default.nix
index c7f2f621a2f6..7c2116a40d1e 100644
--- a/pkgs/development/python-modules/ipwhl/default.nix
+++ b/pkgs/development/python-modules/ipwhl/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "ipwhl";
   version = "1.1.0";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromSourcehut {
     owner = "~cnx";
diff --git a/pkgs/development/python-modules/irctokens/default.nix b/pkgs/development/python-modules/irctokens/default.nix
index 5c5f74d01f9c..c4d3f56c438d 100644
--- a/pkgs/development/python-modules/irctokens/default.nix
+++ b/pkgs/development/python-modules/irctokens/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6"; # f-strings
-
   src = fetchFromGitHub {
     owner = "jesopo";
     repo = "irctokens";
diff --git a/pkgs/development/python-modules/iso3166/default.nix b/pkgs/development/python-modules/iso3166/default.nix
index 30dee04e8ced..4d0a7ad9e205 100644
--- a/pkgs/development/python-modules/iso3166/default.nix
+++ b/pkgs/development/python-modules/iso3166/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "deactivated";
     repo = "python-iso3166";
diff --git a/pkgs/development/python-modules/itsdangerous/default.nix b/pkgs/development/python-modules/itsdangerous/default.nix
index 29d9ea285a55..e9446a2af364 100644
--- a/pkgs/development/python-modules/itsdangerous/default.nix
+++ b/pkgs/development/python-modules/itsdangerous/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-4AUMC32h7qU/+vFJwM+7XG4uK2nEvvIsgfputz5fYXM=";
diff --git a/pkgs/development/python-modules/janus/default.nix b/pkgs/development/python-modules/janus/default.nix
index b4cfb2d61264..350d56f9cd1c 100644
--- a/pkgs/development/python-modules/janus/default.nix
+++ b/pkgs/development/python-modules/janus/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
     sha256 = "sha256-CXDzjg5yVABJbINKNopn7lUdw7WtCiV+Ey9bRvLnd3A=";
   };
 
-  disabled = pythonOlder "3.6";
-
   propagatedBuildInputs = [ typing-extensions ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/jaraco-text/default.nix b/pkgs/development/python-modules/jaraco-text/default.nix
index f58b76d1f35c..e450a2bcefa9 100644
--- a/pkgs/development/python-modules/jaraco-text/default.nix
+++ b/pkgs/development/python-modules/jaraco-text/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "4.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "jaraco_text";
     inherit version;
diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
index 5f2175449c48..43edec84cf16 100644
--- a/pkgs/development/python-modules/jc/default.nix
+++ b/pkgs/development/python-modules/jc/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "jc";
   version = "1.25.5";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "kellyjonbrazil";
diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 0c51b535ea88..c843ec0c9d83 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.19.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "davidhalter";
     repo = "jedi";
diff --git a/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix b/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
index 61b99ba33044..384e5e3d5baf 100644
--- a/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
+++ b/pkgs/development/python-modules/jellyfin-apiclient-python/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "1.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-apiclient-python";
diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
index fa74eec1676a..b568c9e6a2b5 100644
--- a/pkgs/development/python-modules/json-home-client/default.nix
+++ b/pkgs/development/python-modules/json-home-client/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "plinss";
     repo = "json_home_client";
diff --git a/pkgs/development/python-modules/jsonlines/default.nix b/pkgs/development/python-modules/jsonlines/default.nix
index ba7b8bebcdc8..ba28e14a7d79 100644
--- a/pkgs/development/python-modules/jsonlines/default.nix
+++ b/pkgs/development/python-modules/jsonlines/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "4.0.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "wbolster";
     repo = "jsonlines";
diff --git a/pkgs/development/python-modules/jupysql-plugin/default.nix b/pkgs/development/python-modules/jupysql-plugin/default.nix
index 357a971cb17d..be7abab011dd 100644
--- a/pkgs/development/python-modules/jupysql-plugin/default.nix
+++ b/pkgs/development/python-modules/jupysql-plugin/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage rec {
   version = "0.4.5";
 
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   # using pypi archive which includes pre-built assets
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/jupyter-repo2docker/default.nix b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
index e88befd0acd1..30cc3d658441 100644
--- a/pkgs/development/python-modules/jupyter-repo2docker/default.nix
+++ b/pkgs/development/python-modules/jupyter-repo2docker/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "2024.07.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "jupyterhub";
     repo = "repo2docker";
diff --git a/pkgs/development/python-modules/jwt/default.nix b/pkgs/development/python-modules/jwt/default.nix
index c420372cee61..c49c40614c3c 100644
--- a/pkgs/development/python-modules/jwt/default.nix
+++ b/pkgs/development/python-modules/jwt/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "GehirnInc";
     repo = "python-jwt";
diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
index c52d51478e5f..920346365ecb 100644
--- a/pkgs/development/python-modules/keyring-pass/default.nix
+++ b/pkgs/development/python-modules/keyring-pass/default.nix
@@ -11,7 +11,6 @@
 buildPythonPackage rec {
   pname = "keyring-pass";
   version = "0.9.3";
-  disabled = pythonOlder "3.6";
 
   pyproject = true;
 
diff --git a/pkgs/development/python-modules/keyrings-passwordstore/default.nix b/pkgs/development/python-modules/keyrings-passwordstore/default.nix
index 9acd515ce4fe..33690a6a69a9 100644
--- a/pkgs/development/python-modules/keyrings-passwordstore/default.nix
+++ b/pkgs/development/python-modules/keyrings-passwordstore/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "keyrings.passwordstore";
   version = "0.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/kubernetes/default.nix b/pkgs/development/python-modules/kubernetes/default.nix
index de99487b2503..6ac0d20720d4 100644
--- a/pkgs/development/python-modules/kubernetes/default.nix
+++ b/pkgs/development/python-modules/kubernetes/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "32.0.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "kubernetes-client";
     repo = "python";
diff --git a/pkgs/development/python-modules/lacrosse-view/default.nix b/pkgs/development/python-modules/lacrosse-view/default.nix
index a85ec9be666e..1e06f5bcfd8e 100644
--- a/pkgs/development/python-modules/lacrosse-view/default.nix
+++ b/pkgs/development/python-modules/lacrosse-view/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "IceBotYT";
     repo = "lacrosse_view";
diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index cb835bd32ca2..d27395397f40 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "3.5.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
diff --git a/pkgs/development/python-modules/lcov-cobertura/default.nix b/pkgs/development/python-modules/lcov-cobertura/default.nix
index 07c5f4aa4325..ba1a13f9bbb5 100644
--- a/pkgs/development/python-modules/lcov-cobertura/default.nix
+++ b/pkgs/development/python-modules/lcov-cobertura/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "lcov-cobertura";
   version = "2.1.1";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "lcov_cobertura";
diff --git a/pkgs/development/python-modules/ldaptor/default.nix b/pkgs/development/python-modules/ldaptor/default.nix
index c996f7700332..28493177fef4 100644
--- a/pkgs/development/python-modules/ldaptor/default.nix
+++ b/pkgs/development/python-modules/ldaptor/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage rec {
   pname = "ldaptor";
   version = "21.2.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/lexid/default.nix b/pkgs/development/python-modules/lexid/default.nix
index c41d02822cf4..f6dc2e40132c 100644
--- a/pkgs/development/python-modules/lexid/default.nix
+++ b/pkgs/development/python-modules/lexid/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "lexid";
   version = "2021.1006";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
   src = fetchPypi {
     inherit pname version;
     sha256 = "509a3a4cc926d3dbf22b203b18a4c66c25e6473fb7c0e0d30374533ac28bafe5";
diff --git a/pkgs/development/python-modules/libcloud/default.nix b/pkgs/development/python-modules/libcloud/default.nix
index 8fe46bd9572a..f4689863aa37 100644
--- a/pkgs/development/python-modules/libcloud/default.nix
+++ b/pkgs/development/python-modules/libcloud/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "3.8.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-db9MCxI7wiXiTKlfyhw1vjCxnmu4X+6ngUBNQ8QnbJE=";
diff --git a/pkgs/development/python-modules/libversion/default.nix b/pkgs/development/python-modules/libversion/default.nix
index b311d6888d6c..7a504735638c 100644
--- a/pkgs/development/python-modules/libversion/default.nix
+++ b/pkgs/development/python-modules/libversion/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.2.4";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "repology";
     repo = "py-libversion";
diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index bef6495dd28f..214710a6fb3f 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "2025.5.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EZ42Ufnw3sUM1fM3+hTreKr58QOgeRANilXP9uxU/Cs=";
diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
index 2f4bb1c01422..cbf52a4b8191 100644
--- a/pkgs/development/python-modules/linkify-it-py/default.nix
+++ b/pkgs/development/python-modules/linkify-it-py/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "tsutsu3";
     repo = "linkify-it-py";
diff --git a/pkgs/development/python-modules/lion-pytorch/default.nix b/pkgs/development/python-modules/lion-pytorch/default.nix
index 64c21d87f464..e60648df0677 100644
--- a/pkgs/development/python-modules/lion-pytorch/default.nix
+++ b/pkgs/development/python-modules/lion-pytorch/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "lion-pytorch";
   version = "0.2.3";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "lucidrains";
diff --git a/pkgs/development/python-modules/logilab/common.nix b/pkgs/development/python-modules/logilab/common.nix
index cdfa19c1acc2..b7b85fa45c64 100644
--- a/pkgs/development/python-modules/logilab/common.nix
+++ b/pkgs/development/python-modules/logilab/common.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-ojvR2k3Wpj5Ej0OS57I4aFX/cGFVeL/PmT7riCTelws=";
diff --git a/pkgs/development/python-modules/lupupy/default.nix b/pkgs/development/python-modules/lupupy/default.nix
index 424e7a583ff0..b85156869af5 100644
--- a/pkgs/development/python-modules/lupupy/default.nix
+++ b/pkgs/development/python-modules/lupupy/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.3.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-A92Jk6WlRKep3dkbqLiYYHklEh0pyncipRW6swq0mvo=";
diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
index 828da8ce056e..b590059f07b3 100644
--- a/pkgs/development/python-modules/markdown-it-py/default.nix
+++ b/pkgs/development/python-modules/markdown-it-py/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   version = "3.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "markdown-it-py";
diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
index c4e5ad21e819..67db6af7aa1f 100644
--- a/pkgs/development/python-modules/marshmallow-polyfield/default.nix
+++ b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "5.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Bachmann1234";
     repo = "marshmallow-polyfield";
diff --git a/pkgs/development/python-modules/mathlibtools/default.nix b/pkgs/development/python-modules/mathlibtools/default.nix
index d219d6aa9e09..ef149aeec2f2 100644
--- a/pkgs/development/python-modules/mathlibtools/default.nix
+++ b/pkgs/development/python-modules/mathlibtools/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.3.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-mkn0y3NV/acnkqVzi8xd+Sex4QLvxxmt++FtsZmgrGs=";
diff --git a/pkgs/development/python-modules/mbddns/default.nix b/pkgs/development/python-modules/mbddns/default.nix
index d738cca95394..4092385c4bd2 100644
--- a/pkgs/development/python-modules/mbddns/default.nix
+++ b/pkgs/development/python-modules/mbddns/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "thinkl33t";
     repo = "mb-ddns";
diff --git a/pkgs/development/python-modules/mdit-py-plugins/default.nix b/pkgs/development/python-modules/mdit-py-plugins/default.nix
index e15183ec07f2..2abf9888046a 100644
--- a/pkgs/development/python-modules/mdit-py-plugins/default.nix
+++ b/pkgs/development/python-modules/mdit-py-plugins/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.4.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "mdit-py-plugins";
diff --git a/pkgs/development/python-modules/mdurl/default.nix b/pkgs/development/python-modules/mdurl/default.nix
index 8e053530f396..12dce396ce67 100644
--- a/pkgs/development/python-modules/mdurl/default.nix
+++ b/pkgs/development/python-modules/mdurl/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "hukkin";
     repo = "mdurl";
diff --git a/pkgs/development/python-modules/medpy/default.nix b/pkgs/development/python-modules/medpy/default.nix
index 8a3891bef272..68e022f5ae01 100644
--- a/pkgs/development/python-modules/medpy/default.nix
+++ b/pkgs/development/python-modules/medpy/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "loli";
     repo = "medpy";
diff --git a/pkgs/development/python-modules/minidump/default.nix b/pkgs/development/python-modules/minidump/default.nix
index d50fdfaeedfc..85f91d13dc40 100644
--- a/pkgs/development/python-modules/minidump/default.nix
+++ b/pkgs/development/python-modules/minidump/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.0.24";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-964JuUTzsXzPXOzGb5/1p6RbBTR0oTrrAS9MkgRHBDc=";
diff --git a/pkgs/development/python-modules/minimock/default.nix b/pkgs/development/python-modules/minimock/default.nix
index a10fa1f89a7f..c3990d21834c 100644
--- a/pkgs/development/python-modules/minimock/default.nix
+++ b/pkgs/development/python-modules/minimock/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "lowks";
     repo = "minimock";
diff --git a/pkgs/development/python-modules/mock/default.nix b/pkgs/development/python-modules/mock/default.nix
index 9f8895131c6d..dbde7639eeb4 100644
--- a/pkgs/development/python-modules/mock/default.nix
+++ b/pkgs/development/python-modules/mock/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "5.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-TkYOgYYptLFz8y0IvzDTr4Ejr7uOBLtXB6H9R5nlA/A=";
diff --git a/pkgs/development/python-modules/mpd2/default.nix b/pkgs/development/python-modules/mpd2/default.nix
index 7ca19c597c16..fcb31a91bdba 100644
--- a/pkgs/development/python-modules/mpd2/default.nix
+++ b/pkgs/development/python-modules/mpd2/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "3.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-S67DWEzEPtmUjVVZB5+vwmebBrKt4nPpCbNYJlSys/U=";
diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index d7585caecb68..28c81225feb3 100644
--- a/pkgs/development/python-modules/mss/default.nix
+++ b/pkgs/development/python-modules/mss/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "10.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2QPg1RJivw+HgoQc8W6qbX4+HxLq41q0HC4xiDfGY38=";
diff --git a/pkgs/development/python-modules/murmurhash/default.nix b/pkgs/development/python-modules/murmurhash/default.nix
index a508e3257ff8..18dac39fcd07 100644
--- a/pkgs/development/python-modules/murmurhash/default.nix
+++ b/pkgs/development/python-modules/murmurhash/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.13";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-c3JG1B7gD/dLB7C9HwiIvjBNIDzmaOZCyGqmTt4w+Lc=";
diff --git a/pkgs/development/python-modules/mutf8/default.nix b/pkgs/development/python-modules/mutf8/default.nix
index ab7bde62fc6b..9129a0d0c469 100644
--- a/pkgs/development/python-modules/mutf8/default.nix
+++ b/pkgs/development/python-modules/mutf8/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "TkTech";
     repo = "mutf8";
diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
index 719bc45eb8bb..abbabd2c9d44 100644
--- a/pkgs/development/python-modules/mwclient/default.nix
+++ b/pkgs/development/python-modules/mwclient/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   pname = "mwclient";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "mwclient";
     repo = "mwclient";
diff --git a/pkgs/development/python-modules/ndspy/default.nix b/pkgs/development/python-modules/ndspy/default.nix
index f769f2132561..4f7e63f1eda8 100644
--- a/pkgs/development/python-modules/ndspy/default.nix
+++ b/pkgs/development/python-modules/ndspy/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "4.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "RoadrunnerWMC";
     repo = "ndspy";
diff --git a/pkgs/development/python-modules/netifaces-plus/default.nix b/pkgs/development/python-modules/netifaces-plus/default.nix
index dcce0b372d18..8677b117cdfa 100644
--- a/pkgs/development/python-modules/netifaces-plus/default.nix
+++ b/pkgs/development/python-modules/netifaces-plus/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.12.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "tsukumijima";
     repo = "netifaces-plus";
diff --git a/pkgs/development/python-modules/niluclient/default.nix b/pkgs/development/python-modules/niluclient/default.nix
index 6e667a277616..db91e17b3356 100644
--- a/pkgs/development/python-modules/niluclient/default.nix
+++ b/pkgs/development/python-modules/niluclient/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "11ymn0cr4lchrcnf2xxlgljw223gwln01gxwr7mcgf95yc4006iq";
diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index 76e334c8ba9c..c8f41d282237 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.3.43";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "ms7m";
     repo = "notify-py";
diff --git a/pkgs/development/python-modules/numba-scipy/default.nix b/pkgs/development/python-modules/numba-scipy/default.nix
index 05c07632a979..a7715fdde9cd 100644
--- a/pkgs/development/python-modules/numba-scipy/default.nix
+++ b/pkgs/development/python-modules/numba-scipy/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.4.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-RDZF1mNcZnrcOzjQpjbZq8yXHnjeLAeAjYmvzXvFhEQ=";
diff --git a/pkgs/development/python-modules/ocifs/default.nix b/pkgs/development/python-modules/ocifs/default.nix
index 55d9ddc790dd..1f6c6e1fcdbb 100644
--- a/pkgs/development/python-modules/ocifs/default.nix
+++ b/pkgs/development/python-modules/ocifs/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "ocifs";
diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
index c21ee73c3e05..3603858b035e 100644
--- a/pkgs/development/python-modules/omegaconf/default.nix
+++ b/pkgs/development/python-modules/omegaconf/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "2.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "omry";
     repo = "omegaconf";
diff --git a/pkgs/development/python-modules/ondilo/default.nix b/pkgs/development/python-modules/ondilo/default.nix
index 8ad584bbb62c..9b4c4ffe0c04 100644
--- a/pkgs/development/python-modules/ondilo/default.nix
+++ b/pkgs/development/python-modules/ondilo/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "JeromeHXP";
     repo = "ondilo";
diff --git a/pkgs/development/python-modules/open-garage/default.nix b/pkgs/development/python-modules/open-garage/default.nix
index ff50be9476e4..87184b357b09 100644
--- a/pkgs/development/python-modules/open-garage/default.nix
+++ b/pkgs/development/python-modules/open-garage/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Danielhiversen";
     repo = "pyOpenGarage";
diff --git a/pkgs/development/python-modules/openerz-api/default.nix b/pkgs/development/python-modules/openerz-api/default.nix
index e78b44531b40..6b17e25abb6d 100644
--- a/pkgs/development/python-modules/openerz-api/default.nix
+++ b/pkgs/development/python-modules/openerz-api/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "misialq";
     repo = "openerz-api";
diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index e486b8236000..514d67f7c14c 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "2.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = "openhomedevice";
diff --git a/pkgs/development/python-modules/overly/default.nix b/pkgs/development/python-modules/overly/default.nix
index ea3b291700a0..3bf3047f3f0a 100644
--- a/pkgs/development/python-modules/overly/default.nix
+++ b/pkgs/development/python-modules/overly/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   pname = "overly";
   version = "0.1.85";
 
-  disabled = pythonOlder "3.6";
-
   format = "setuptools";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index 17a4955eccb3..4ed0894636bb 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromSourcehut {
     owner = "~cnx";
     repo = "palace";
diff --git a/pkgs/development/python-modules/parso/default.nix b/pkgs/development/python-modules/parso/default.nix
index e39173147e7d..ae3de3d63dac 100644
--- a/pkgs/development/python-modules/parso/default.nix
+++ b/pkgs/development/python-modules/parso/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "parso";
   version = "0.8.4";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pdunehd/default.nix b/pkgs/development/python-modules/pdunehd/default.nix
index cfcb37d7c3c1..1581d99b05ca 100644
--- a/pkgs/development/python-modules/pdunehd/default.nix
+++ b/pkgs/development/python-modules/pdunehd/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.3.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "valentinalexeev";
     repo = "pdunehd";
diff --git a/pkgs/development/python-modules/pefile/default.nix b/pkgs/development/python-modules/pefile/default.nix
index 5a6aa99e462e..32c026e4d88f 100644
--- a/pkgs/development/python-modules/pefile/default.nix
+++ b/pkgs/development/python-modules/pefile/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2024.8.26";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   # DON'T fetch from github, the repo is >60 MB due to test artifacts, which we cannot use
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/persist-queue/default.nix b/pkgs/development/python-modules/persist-queue/default.nix
index bbadd55d3afe..d911180a6ac7 100644
--- a/pkgs/development/python-modules/persist-queue/default.nix
+++ b/pkgs/development/python-modules/persist-queue/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
     hash = "sha256-P/t0aQLTAj/QnrRol2Cf3ubHexZB8Z4vyNmNdEvfyEU=";
   };
 
-  disabled = pythonOlder "3.6";
-
   nativeCheckInputs = [
     nose2
     msgpack
diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
index 3e724d6a8c4c..6e3c0a853a55 100644
--- a/pkgs/development/python-modules/pgpy/default.nix
+++ b/pkgs/development/python-modules/pgpy/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   pname = "pgpy";
   version = "0.6.0";
 
-  disabled = pythonOlder "3.6";
-
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/phone-modem/default.nix b/pkgs/development/python-modules/phone-modem/default.nix
index aea3e26e3e6a..58967779a4e7 100644
--- a/pkgs/development/python-modules/phone-modem/default.nix
+++ b/pkgs/development/python-modules/phone-modem/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "phone_modem";
     inherit version;
diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
index 1f4513ec6d89..e217220ca890 100644
--- a/pkgs/development/python-modules/pijuice/default.nix
+++ b/pkgs/development/python-modules/pijuice/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "pijuice";
   version = "1.7";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "PiSupply";
diff --git a/pkgs/development/python-modules/pip-requirements-parser/default.nix b/pkgs/development/python-modules/pip-requirements-parser/default.nix
index 61ed71d1b4c8..7265fc6de020 100644
--- a/pkgs/development/python-modules/pip-requirements-parser/default.nix
+++ b/pkgs/development/python-modules/pip-requirements-parser/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "32.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "nexB";
     repo = "pip-requirements-parser";
diff --git a/pkgs/development/python-modules/pipdate/default.nix b/pkgs/development/python-modules/pipdate/default.nix
index 751b8de30004..effad12930fc 100644
--- a/pkgs/development/python-modules/pipdate/default.nix
+++ b/pkgs/development/python-modules/pipdate/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage rec {
   pname = "pipdate";
   version = "0.5.6";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/plaid-python/default.nix b/pkgs/development/python-modules/plaid-python/default.nix
index 2a8af9ff4074..3f9d08eec739 100644
--- a/pkgs/development/python-modules/plaid-python/default.nix
+++ b/pkgs/development/python-modules/plaid-python/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "35.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "plaid_python";
     inherit version;
diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 8767a7f56239..9fcd8952ab23 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "0.9.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "PythonOT";
     repo = "POT";
diff --git a/pkgs/development/python-modules/pproxy/default.nix b/pkgs/development/python-modules/pproxy/default.nix
index c08d2de25aa8..cff36f71fcd9 100644
--- a/pkgs/development/python-modules/pproxy/default.nix
+++ b/pkgs/development/python-modules/pproxy/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.7.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "qwj";
     repo = "python-proxy";
diff --git a/pkgs/development/python-modules/ppscore/default.nix b/pkgs/development/python-modules/ppscore/default.nix
index 2dcafee09403..90050baef501 100644
--- a/pkgs/development/python-modules/ppscore/default.nix
+++ b/pkgs/development/python-modules/ppscore/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "8080labs";
     repo = "ppscore";
diff --git a/pkgs/development/python-modules/preprocess-cancellation/default.nix b/pkgs/development/python-modules/preprocess-cancellation/default.nix
index 58c381d04740..d655332c7d89 100644
--- a/pkgs/development/python-modules/preprocess-cancellation/default.nix
+++ b/pkgs/development/python-modules/preprocess-cancellation/default.nix
@@ -11,7 +11,6 @@
 buildPythonPackage rec {
   pname = "preprocess-cancellation";
   version = "0.2.1";
-  disabled = pythonOlder "3.6"; # >= 3.6
   pyproject = true;
 
   # No tests in PyPI
diff --git a/pkgs/development/python-modules/priority/default.nix b/pkgs/development/python-modules/priority/default.nix
index 9ab126ec911b..6622c5fad8c1 100644
--- a/pkgs/development/python-modules/priority/default.nix
+++ b/pkgs/development/python-modules/priority/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "c965d54f1b8d0d0b19479db3924c7c36cf672dbf2aec92d43fbdaf4492ba18c0";
diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
index 8e69e1c743d3..4e1715896b6c 100644
--- a/pkgs/development/python-modules/protonup-ng/default.nix
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "protonup-ng";
   version = "0.2.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
index 9b861f821a4a..bac4d4744461 100644
--- a/pkgs/development/python-modules/pure-python-adb/default.nix
+++ b/pkgs/development/python-modules/pure-python-adb/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.3.0.dev0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "0kdr7w2fhgjpcf1k3l6an9im583iqkr6v8hb4q1zw30nh3bqkk0f";
diff --git a/pkgs/development/python-modules/py-canary/default.nix b/pkgs/development/python-modules/py-canary/default.nix
index 05f9d26c87b5..82244cab3ee7 100644
--- a/pkgs/development/python-modules/py-canary/default.nix
+++ b/pkgs/development/python-modules/py-canary/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.5.4";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "snjoetw";
     repo = "py-canary";
diff --git a/pkgs/development/python-modules/py3langid/default.nix b/pkgs/development/python-modules/py3langid/default.nix
index bbc8b3492e80..13f54dc46650 100644
--- a/pkgs/development/python-modules/py3langid/default.nix
+++ b/pkgs/development/python-modules/py3langid/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-CodaAxpYqvnb2nu4KF/XXoAae9J2IW/6vgN5AdS0Sew=";
diff --git a/pkgs/development/python-modules/pybbox/default.nix b/pkgs/development/python-modules/pybbox/default.nix
index 265d8abc7ccc..205e135644b8 100644
--- a/pkgs/development/python-modules/pybbox/default.nix
+++ b/pkgs/development/python-modules/pybbox/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.0.5-alpha";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "HydrelioxGitHub";
     repo = "pybbox";
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 883a879d3b1f..bd07746f176a 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   pname = "pycairo";
   version = "1.27.0";
 
-  disabled = pythonOlder "3.6";
-
   format = "other";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/pycasbin/default.nix b/pkgs/development/python-modules/pycasbin/default.nix
index 40129fd8e1fb..394a42c4525f 100644
--- a/pkgs/development/python-modules/pycasbin/default.nix
+++ b/pkgs/development/python-modules/pycasbin/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "1.45.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "casbin";
     repo = "pycasbin";
diff --git a/pkgs/development/python-modules/pyclimacell/default.nix b/pkgs/development/python-modules/pyclimacell/default.nix
index 992c20aafe2f..7ab986fa539c 100644
--- a/pkgs/development/python-modules/pyclimacell/default.nix
+++ b/pkgs/development/python-modules/pyclimacell/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "pyclimacell";
   version = "0.18.2";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "raman325";
diff --git a/pkgs/development/python-modules/pycontrol4/default.nix b/pkgs/development/python-modules/pycontrol4/default.nix
index 6b85f6ba3f18..9810a3003ecb 100644
--- a/pkgs/development/python-modules/pycontrol4/default.nix
+++ b/pkgs/development/python-modules/pycontrol4/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   pname = "pycontrol4";
   version = "1.2.1";
 
-  disabled = pythonOlder "3.6";
-
   pyproject = true;
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
index 770d7c3ca29a..f5592971d044 100644
--- a/pkgs/development/python-modules/pycritty/default.nix
+++ b/pkgs/development/python-modules/pycritty/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "pycritty";
   version = "0.4.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pydelijn/default.nix b/pkgs/development/python-modules/pydelijn/default.nix
index c64eef1c9a63..43ed1a1d7ddb 100644
--- a/pkgs/development/python-modules/pydelijn/default.nix
+++ b/pkgs/development/python-modules/pydelijn/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xyBq2h3ipUarkjCXq9GIbY7bhsf9729aQwHde3o5K6g=";
diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
index 5fddd80b55e1..7487757c625c 100644
--- a/pkgs/development/python-modules/pydocstyle/default.nix
+++ b/pkgs/development/python-modules/pydocstyle/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "6.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "pydocstyle";
diff --git a/pkgs/development/python-modules/pydoods/default.nix b/pkgs/development/python-modules/pydoods/default.nix
index e74d54245d18..e487b30a049f 100644
--- a/pkgs/development/python-modules/pydoods/default.nix
+++ b/pkgs/development/python-modules/pydoods/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1brpcfj1iy9mhf2inla4gi681zlh7g4qvhr6vrprk6r693glpn3x";
diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
index b6a54fb7f945..5ca1c0ce3dab 100644
--- a/pkgs/development/python-modules/pydruid/default.nix
+++ b/pkgs/development/python-modules/pydruid/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.6.5";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     repo = "pydruid";
     owner = "druid-io";
diff --git a/pkgs/development/python-modules/pyexiftool/default.nix b/pkgs/development/python-modules/pyexiftool/default.nix
index 7ca78cee7225..e89c874e6ff1 100644
--- a/pkgs/development/python-modules/pyexiftool/default.nix
+++ b/pkgs/development/python-modules/pyexiftool/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.5.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "sylikc";
     repo = "pyexiftool";
diff --git a/pkgs/development/python-modules/pyface/default.nix b/pkgs/development/python-modules/pyface/default.nix
index 51d7b089fa72..d012009c766b 100644
--- a/pkgs/development/python-modules/pyface/default.nix
+++ b/pkgs/development/python-modules/pyface/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "8.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-fhNhg0e3pkjtIM29T9GlFkj1AQKR815OD/G/cKcgy/g=";
diff --git a/pkgs/development/python-modules/pyflexit/default.nix b/pkgs/development/python-modules/pyflexit/default.nix
index 5ab6a9ef72d9..27b53ff33450 100644
--- a/pkgs/development/python-modules/pyflexit/default.nix
+++ b/pkgs/development/python-modules/pyflexit/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   version = "0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Sabesto";
     repo = "pyflexit";
diff --git a/pkgs/development/python-modules/pyfreedompro/default.nix b/pkgs/development/python-modules/pyfreedompro/default.nix
index bbb476654714..f7ac9cecd8e5 100644
--- a/pkgs/development/python-modules/pyfreedompro/default.nix
+++ b/pkgs/development/python-modules/pyfreedompro/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "92812070a0c74761fa0c8cac98ddbe0bca781c8de80e2b08dbd04492e831c172";
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 9948a21bdec6..b5255bad1869 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -26,7 +26,6 @@ buildPythonPackage rec {
   version = "2.0.10";
   format = "setuptools";
   pname = "pyglet";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pygltflib/default.nix b/pkgs/development/python-modules/pygltflib/default.nix
index 6e6aefe3bdf8..c9b954cddc65 100644
--- a/pkgs/development/python-modules/pygltflib/default.nix
+++ b/pkgs/development/python-modules/pygltflib/default.nix
@@ -24,8 +24,6 @@ buildPythonPackage rec {
   version = "1.16.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitLab {
     owner = "dodgyville";
     repo = "pygltflib";
diff --git a/pkgs/development/python-modules/pyhive-integration/default.nix b/pkgs/development/python-modules/pyhive-integration/default.nix
index 45c0d7196c92..6fee5d569613 100644
--- a/pkgs/development/python-modules/pyhive-integration/default.nix
+++ b/pkgs/development/python-modules/pyhive-integration/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Pyhass";
     repo = "Pyhiveapi";
diff --git a/pkgs/development/python-modules/pyhomepilot/default.nix b/pkgs/development/python-modules/pyhomepilot/default.nix
index a51e73c4109c..85a69b2e8245 100644
--- a/pkgs/development/python-modules/pyhomepilot/default.nix
+++ b/pkgs/development/python-modules/pyhomepilot/default.nix
@@ -10,7 +10,6 @@ buildPythonPackage rec {
   pname = "pyhomepilot";
   version = "0.0.3";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "nico0302";
diff --git a/pkgs/development/python-modules/pyhomeworks/default.nix b/pkgs/development/python-modules/pyhomeworks/default.nix
index 48726ee97260..8e59f5ded311 100644
--- a/pkgs/development/python-modules/pyhomeworks/default.nix
+++ b/pkgs/development/python-modules/pyhomeworks/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Jq+rjhjmnPFNaEuCHyi+8i20RgLf1rpZg6QqwE7ax7M=";
diff --git a/pkgs/development/python-modules/pykulersky/default.nix b/pkgs/development/python-modules/pykulersky/default.nix
index 2af5ad5c402b..787d7734e9c9 100644
--- a/pkgs/development/python-modules/pykulersky/default.nix
+++ b/pkgs/development/python-modules/pykulersky/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.5.8";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "emlove";
     repo = "pykulersky";
diff --git a/pkgs/development/python-modules/pylddwrap/default.nix b/pkgs/development/python-modules/pylddwrap/default.nix
index f4b4ea8ff7a5..014c758669d5 100644
--- a/pkgs/development/python-modules/pylddwrap/default.nix
+++ b/pkgs/development/python-modules/pylddwrap/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage rec {
   pname = "pylddwrap";
   version = "1.2.2";
   pyproject = true;
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Parquery";
diff --git a/pkgs/development/python-modules/pylgnetcast/default.nix b/pkgs/development/python-modules/pylgnetcast/default.nix
index 0a7bb8dab9fa..f3d10d25b429 100644
--- a/pkgs/development/python-modules/pylgnetcast/default.nix
+++ b/pkgs/development/python-modules/pylgnetcast/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.3.9";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Drafteed";
     repo = "python-lgnetcast";
diff --git a/pkgs/development/python-modules/pylnk3/default.nix b/pkgs/development/python-modules/pylnk3/default.nix
index e4aa915fb9c5..78ed6092caf4 100644
--- a/pkgs/development/python-modules/pylnk3/default.nix
+++ b/pkgs/development/python-modules/pylnk3/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit version;
     pname = "pylnk3";
diff --git a/pkgs/development/python-modules/pyls-flake8/default.nix b/pkgs/development/python-modules/pyls-flake8/default.nix
index da93d28ab60f..c49c86dce2d8 100644
--- a/pkgs/development/python-modules/pyls-flake8/default.nix
+++ b/pkgs/development/python-modules/pyls-flake8/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage {
   pname = "pyls-flake8";
   version = "0.4.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "emanspeaks";
diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index 5f5b26a17acb..f1a88b896ffd 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   ];
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit version;
     pname = "PyNaCl";
diff --git a/pkgs/development/python-modules/pynello/default.nix b/pkgs/development/python-modules/pynello/default.nix
index 9aa53b8a0251..ad49fd51805b 100644
--- a/pkgs/development/python-modules/pynello/default.nix
+++ b/pkgs/development/python-modules/pynello/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pschmitt";
     repo = "pynello";
diff --git a/pkgs/development/python-modules/pynx584/default.nix b/pkgs/development/python-modules/pynx584/default.nix
index 524ddcc430d5..7b0d40261afc 100644
--- a/pkgs/development/python-modules/pynx584/default.nix
+++ b/pkgs/development/python-modules/pynx584/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage {
   version = "0.8.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "pynx584";
diff --git a/pkgs/development/python-modules/pyombi/default.nix b/pkgs/development/python-modules/pyombi/default.nix
index 5362e490e7e7..91ef116d6357 100644
--- a/pkgs/development/python-modules/pyombi/default.nix
+++ b/pkgs/development/python-modules/pyombi/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.10";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1ykbmdc2v05ly9q358j7g73ma9fsqdlclc8i0k1yd0bn7219icpx";
diff --git a/pkgs/development/python-modules/pyps4-2ndscreen/default.nix b/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
index 36ea2e7e101c..eb01d20cd3b5 100644
--- a/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
+++ b/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "ktnrg45";
     repo = "pyps4-2ndscreen";
diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
index 1126700a431d..ac32c4058170 100644
--- a/pkgs/development/python-modules/pyradiomics/default.nix
+++ b/pkgs/development/python-modules/pyradiomics/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "3.1.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "AIM-Harvard";
     repo = "pyradiomics";
diff --git a/pkgs/development/python-modules/pyradios/default.nix b/pkgs/development/python-modules/pyradios/default.nix
index 1b6832ae642c..e58f0a63abbf 100644
--- a/pkgs/development/python-modules/pyradios/default.nix
+++ b/pkgs/development/python-modules/pyradios/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "2.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-FRAd1M8JZIsogLa/W78IQddMxG0Z8tAP+IiVtHU9fp4=";
diff --git a/pkgs/development/python-modules/pyrmvtransport/default.nix b/pkgs/development/python-modules/pyrmvtransport/default.nix
index 1da4794cd2cb..af05d798695c 100644
--- a/pkgs/development/python-modules/pyrmvtransport/default.nix
+++ b/pkgs/development/python-modules/pyrmvtransport/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "0.3.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "cgtobi";
     repo = "pyrmvtransport";
diff --git a/pkgs/development/python-modules/pysatochip/default.nix b/pkgs/development/python-modules/pysatochip/default.nix
index 0921aa790e80..bc09d0f3b344 100644
--- a/pkgs/development/python-modules/pysatochip/default.nix
+++ b/pkgs/development/python-modules/pysatochip/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage rec {
   pname = "pysatochip";
   version = "0.15.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "toporin";
diff --git a/pkgs/development/python-modules/pysdcp/default.nix b/pkgs/development/python-modules/pysdcp/default.nix
index 091eb865359b..92759cb9c410 100644
--- a/pkgs/development/python-modules/pysdcp/default.nix
+++ b/pkgs/development/python-modules/pysdcp/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   version = "1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "pySDCP";
     inherit version;
diff --git a/pkgs/development/python-modules/pysecuritas/default.nix b/pkgs/development/python-modules/pysecuritas/default.nix
index 118518859d0b..eff37a1cc8ca 100644
--- a/pkgs/development/python-modules/pysecuritas/default.nix
+++ b/pkgs/development/python-modules/pysecuritas/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.1.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-W3DLZCXUH9y5NPipFEu6URmKN+oVXMgeDF1rfKtxRng=";
diff --git a/pkgs/development/python-modules/pyslurm/default.nix b/pkgs/development/python-modules/pyslurm/default.nix
index 4361c2fbc223..08f43b213937 100644
--- a/pkgs/development/python-modules/pyslurm/default.nix
+++ b/pkgs/development/python-modules/pyslurm/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "24.11.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     repo = "pyslurm";
     owner = "PySlurm";
diff --git a/pkgs/development/python-modules/pyspice/default.nix b/pkgs/development/python-modules/pyspice/default.nix
index b9419aeeb7dc..2c908dc91515 100644
--- a/pkgs/development/python-modules/pyspice/default.nix
+++ b/pkgs/development/python-modules/pyspice/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage rec {
   pname = "pyspice";
   version = "1.5";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "PySpice";
diff --git a/pkgs/development/python-modules/pysqlitecipher/default.nix b/pkgs/development/python-modules/pysqlitecipher/default.nix
index b1ff35671ad2..57d0394a671b 100644
--- a/pkgs/development/python-modules/pysqlitecipher/default.nix
+++ b/pkgs/development/python-modules/pysqlitecipher/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   pname = "pysqlitecipher";
   version = "0.22";
 
-  disabled = pythonOlder "3.6";
-
   format = "setuptools";
 
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/pytest-freezer/default.nix b/pkgs/development/python-modules/pytest-freezer/default.nix
index 9f5e8f724dcf..98b164a8e7b7 100644
--- a/pkgs/development/python-modules/pytest-freezer/default.nix
+++ b/pkgs/development/python-modules/pytest-freezer/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.4.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-freezer";
diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
index 0f87a6cf7697..9c1f5cdc5e1d 100644
--- a/pkgs/development/python-modules/pytest-harvest/default.nix
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "1.10.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "smarie";
     repo = "python-pytest-harvest";
diff --git a/pkgs/development/python-modules/pytest-html/default.nix b/pkgs/development/python-modules/pytest-html/default.nix
index 769eaffc3e03..fbaff2be782c 100644
--- a/pkgs/development/python-modules/pytest-html/default.nix
+++ b/pkgs/development/python-modules/pytest-html/default.nix
@@ -40,8 +40,6 @@ buildPythonPackage {
   inherit pname version src;
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   nativeBuildInputs = [
     hatch-vcs
     hatchling
diff --git a/pkgs/development/python-modules/pytest-localserver/default.nix b/pkgs/development/python-modules/pytest-localserver/default.nix
index ca04db9f65ba..d2fbf6011a45 100644
--- a/pkgs/development/python-modules/pytest-localserver/default.nix
+++ b/pkgs/development/python-modules/pytest-localserver/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.9.0.post0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "pytest_localserver";
     inherit version;
diff --git a/pkgs/development/python-modules/pytest-mockservers/default.nix b/pkgs/development/python-modules/pytest-mockservers/default.nix
index 4f521fc236bf..8fc9d41fb3e4 100644
--- a/pkgs/development/python-modules/pytest-mockservers/default.nix
+++ b/pkgs/development/python-modules/pytest-mockservers/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage rec {
   pname = "pytest-mockservers";
   version = "0.6.0";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Gr1N";
diff --git a/pkgs/development/python-modules/pytest-relaxed/default.nix b/pkgs/development/python-modules/pytest-relaxed/default.nix
index a706d0fc87dc..4776124d4866 100644
--- a/pkgs/development/python-modules/pytest-relaxed/default.nix
+++ b/pkgs/development/python-modules/pytest-relaxed/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-lW6gKOww27+2gN2Oe0p/uPgKI5WV6Ius4Bi/LA1xgkg=";
diff --git a/pkgs/development/python-modules/pytest-subprocess/default.nix b/pkgs/development/python-modules/pytest-subprocess/default.nix
index 9b61a0526f83..ac2929620b48 100644
--- a/pkgs/development/python-modules/pytest-subprocess/default.nix
+++ b/pkgs/development/python-modules/pytest-subprocess/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.5.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "aklajnert";
     repo = "pytest-subprocess";
diff --git a/pkgs/development/python-modules/python-awair/default.nix b/pkgs/development/python-modules/python-awair/default.nix
index c814188477fa..10e57160015e 100644
--- a/pkgs/development/python-modules/python-awair/default.nix
+++ b/pkgs/development/python-modules/python-awair/default.nix
@@ -15,7 +15,6 @@ buildPythonPackage rec {
   pname = "python-awair";
   version = "0.2.4";
   format = "pyproject";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "ahayworth";
diff --git a/pkgs/development/python-modules/python-google-nest/default.nix b/pkgs/development/python-modules/python-google-nest/default.nix
index 39e4b707c5b9..cd61d46cf011 100644
--- a/pkgs/development/python-modules/python-google-nest/default.nix
+++ b/pkgs/development/python-modules/python-google-nest/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "5.2.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-qL4Qk2NW41Sb9raF0vnEb04w3uyaWPauDnNY+DvnNgQ=";
diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
index 3ef438678abb..0aae9d401089 100644
--- a/pkgs/development/python-modules/python-ldap/default.nix
+++ b/pkgs/development/python-modules/python-ldap/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "3.4.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "python-ldap";
     repo = "python-ldap";
diff --git a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
index 76570a030980..aba17f73fc6f 100644
--- a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
+++ b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "python-mpv-jsonipc";
   version = "1.2.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "iwalton3";
diff --git a/pkgs/development/python-modules/python-poppler/default.nix b/pkgs/development/python-modules/python-poppler/default.nix
index d505bf39af50..2d65fc4bae93 100644
--- a/pkgs/development/python-modules/python-poppler/default.nix
+++ b/pkgs/development/python-modules/python-poppler/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit version;
     pname = "python_poppler";
diff --git a/pkgs/development/python-modules/python-rabbitair/default.nix b/pkgs/development/python-modules/python-rabbitair/default.nix
index 6a158f0fc1b8..c737756d7b85 100644
--- a/pkgs/development/python-modules/python-rabbitair/default.nix
+++ b/pkgs/development/python-modules/python-rabbitair/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.0.8";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "rabbit-air";
     repo = "python-rabbitair";
diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
index d509215d255d..9b3f68b7828a 100644
--- a/pkgs/development/python-modules/python-snap7/default.nix
+++ b/pkgs/development/python-modules/python-snap7/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "gijzelaerr";
     repo = "python-snap7";
diff --git a/pkgs/development/python-modules/python-twitch-client/default.nix b/pkgs/development/python-modules/python-twitch-client/default.nix
index a47ec56941fb..de725fd0a064 100644
--- a/pkgs/development/python-modules/python-twitch-client/default.nix
+++ b/pkgs/development/python-modules/python-twitch-client/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.7.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "tsifrer";
     repo = "python-twitch-client";
diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
index ae3678b3d9ba..de25644b615e 100644
--- a/pkgs/development/python-modules/pytm/default.nix
+++ b/pkgs/development/python-modules/pytm/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "pytm";
   version = "1.3.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "izar";
diff --git a/pkgs/development/python-modules/pytransportnsw/default.nix b/pkgs/development/python-modules/pytransportnsw/default.nix
index db65727bf85d..763d949a1990 100644
--- a/pkgs/development/python-modules/pytransportnsw/default.nix
+++ b/pkgs/development/python-modules/pytransportnsw/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "PyTransportNSW";
     inherit version;
diff --git a/pkgs/development/python-modules/pyvcd/default.nix b/pkgs/development/python-modules/pyvcd/default.nix
index e37c7989dc29..b0949e09a8e3 100644
--- a/pkgs/development/python-modules/pyvcd/default.nix
+++ b/pkgs/development/python-modules/pyvcd/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   version = "0.4.1";
   format = "setuptools";
   pname = "pyvcd";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/pyvesync/default.nix b/pkgs/development/python-modules/pyvesync/default.nix
index fbc5ae395b98..8f0a903f1edd 100644
--- a/pkgs/development/python-modules/pyvesync/default.nix
+++ b/pkgs/development/python-modules/pyvesync/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2.1.18";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "webdjoe";
     repo = "pyvesync";
diff --git a/pkgs/development/python-modules/pyw215/default.nix b/pkgs/development/python-modules/pyw215/default.nix
index 44c3bfbe873f..cfd76c424a2c 100644
--- a/pkgs/development/python-modules/pyw215/default.nix
+++ b/pkgs/development/python-modules/pyw215/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-AQRGXpuduHRMozEZQMNLX5f5GtJa3T/5rHIGqGvWUP4=";
diff --git a/pkgs/development/python-modules/pywebpush/default.nix b/pkgs/development/python-modules/pywebpush/default.nix
index 08487c7109c9..a3f1191701c4 100644
--- a/pkgs/development/python-modules/pywebpush/default.nix
+++ b/pkgs/development/python-modules/pywebpush/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-WEh448JD6HOiLbiJVQXZVxW8eW73TMG4/pn1lhdBYeM=";
diff --git a/pkgs/development/python-modules/pyyaml-env-tag/default.nix b/pkgs/development/python-modules/pyyaml-env-tag/default.nix
index 8167c85c6534..7523cbd286b5 100644
--- a/pkgs/development/python-modules/pyyaml-env-tag/default.nix
+++ b/pkgs/development/python-modules/pyyaml-env-tag/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "pyyaml-env-tag";
   version = "0.1";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "pyyaml_env_tag";
diff --git a/pkgs/development/python-modules/pyzmq/default.nix b/pkgs/development/python-modules/pyzmq/default.nix
index 40789b68dbc0..70a560bdf63f 100644
--- a/pkgs/development/python-modules/pyzmq/default.nix
+++ b/pkgs/development/python-modules/pyzmq/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
   version = "26.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-S9E/hfgJYvkaZRpzVv4EcnkaX3qS8ieCK1rPRHlcYm0=";
diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
index 4c182113c8fa..1ac9b874e6cf 100644
--- a/pkgs/development/python-modules/qemu/default.nix
+++ b/pkgs/development/python-modules/qemu/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage {
   version = "0.6.1.0a1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = qemu.src;
 
   prePatch = ''
diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
index ef15dc42303c..bae8610c92b4 100644
--- a/pkgs/development/python-modules/qiskit-aer/default.nix
+++ b/pkgs/development/python-modules/qiskit-aer/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage rec {
   version = "0.16.0.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit-aer";
diff --git a/pkgs/development/python-modules/qiskit-finance/default.nix b/pkgs/development/python-modules/qiskit-finance/default.nix
index 56551914b2e4..2509e63189f4 100644
--- a/pkgs/development/python-modules/qiskit-finance/default.nix
+++ b/pkgs/development/python-modules/qiskit-finance/default.nix
@@ -30,8 +30,6 @@ buildPythonPackage rec {
   version = "0.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "qiskit";
     repo = pname;
diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
index 089fdde389ce..02dbaa0350bf 100644
--- a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
+++ b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
@@ -44,8 +44,6 @@ buildPythonPackage rec {
   version = "0.20.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = pname;
diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
index d4d34101e7cb..c31eb08a757e 100644
--- a/pkgs/development/python-modules/qiskit-ignis/default.nix
+++ b/pkgs/development/python-modules/qiskit-ignis/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
   version = "0.7.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   # Pypi's tarball doesn't contain tests
   src = fetchFromGitHub {
     owner = "Qiskit";
diff --git a/pkgs/development/python-modules/qiskit-machine-learning/default.nix b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
index 4a872f34f554..fabe2342d5d5 100644
--- a/pkgs/development/python-modules/qiskit-machine-learning/default.nix
+++ b/pkgs/development/python-modules/qiskit-machine-learning/default.nix
@@ -27,8 +27,6 @@ buildPythonPackage rec {
   version = "0.8.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "qiskit";
     repo = pname;
diff --git a/pkgs/development/python-modules/qiskit-nature/default.nix b/pkgs/development/python-modules/qiskit-nature/default.nix
index f8419b9810d4..5509f0d35055 100644
--- a/pkgs/development/python-modules/qiskit-nature/default.nix
+++ b/pkgs/development/python-modules/qiskit-nature/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   version = "0.7.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = pname;
diff --git a/pkgs/development/python-modules/qiskit-optimization/default.nix b/pkgs/development/python-modules/qiskit-optimization/default.nix
index c2408686d6ff..74cb30d4cbd8 100644
--- a/pkgs/development/python-modules/qiskit-optimization/default.nix
+++ b/pkgs/development/python-modules/qiskit-optimization/default.nix
@@ -26,8 +26,6 @@ buildPythonPackage rec {
   version = "0.6.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "qiskit";
     repo = pname;
diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
index ac39260c0df0..85a1a496be23 100644
--- a/pkgs/development/python-modules/qiskit/default.nix
+++ b/pkgs/development/python-modules/qiskit/default.nix
@@ -36,8 +36,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Qiskit";
     repo = "qiskit";
diff --git a/pkgs/development/python-modules/qualysclient/default.nix b/pkgs/development/python-modules/qualysclient/default.nix
index 85e167689cfe..f9c78b6afc67 100644
--- a/pkgs/development/python-modules/qualysclient/default.nix
+++ b/pkgs/development/python-modules/qualysclient/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "0.0.4.8.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "woodtechie1428";
     repo = "qualysclient";
diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
index 18ef2dca507b..f314d2083f6c 100644
--- a/pkgs/development/python-modules/quandl/default.nix
+++ b/pkgs/development/python-modules/quandl/default.nix
@@ -25,8 +25,6 @@ buildPythonPackage rec {
   version = "3.7.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit version;
     pname = "Quandl";
diff --git a/pkgs/development/python-modules/quantiphy-eval/default.nix b/pkgs/development/python-modules/quantiphy-eval/default.nix
index a95cf4903b5d..a81ca084b69e 100644
--- a/pkgs/development/python-modules/quantiphy-eval/default.nix
+++ b/pkgs/development/python-modules/quantiphy-eval/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.5";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "KenKundert";
     repo = "quantiphy_eval";
diff --git a/pkgs/development/python-modules/radiotherm/default.nix b/pkgs/development/python-modules/radiotherm/default.nix
index cea8791fdb8c..dfd451c30189 100644
--- a/pkgs/development/python-modules/radiotherm/default.nix
+++ b/pkgs/development/python-modules/radiotherm/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage rec {
   pname = "radiotherm";
   version = "2.1.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "mhrivnak";
diff --git a/pkgs/development/python-modules/rangeparser/default.nix b/pkgs/development/python-modules/rangeparser/default.nix
index 60330d213a24..dd79df3b2ed5 100644
--- a/pkgs/development/python-modules/rangeparser/default.nix
+++ b/pkgs/development/python-modules/rangeparser/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "RangeParser";
     inherit version;
diff --git a/pkgs/development/python-modules/rapidgzip/default.nix b/pkgs/development/python-modules/rapidgzip/default.nix
index 230f94c0ad73..9e1ea706ea79 100644
--- a/pkgs/development/python-modules/rapidgzip/default.nix
+++ b/pkgs/development/python-modules/rapidgzip/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.14.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-sHtL5TKVR6iP9pRg0/omw0gXqxgEQG8VcTAzkL3jjWs=";
diff --git a/pkgs/development/python-modules/rarfile/default.nix b/pkgs/development/python-modules/rarfile/default.nix
index 0c6cf5586eb6..7f75466cf871 100644
--- a/pkgs/development/python-modules/rarfile/default.nix
+++ b/pkgs/development/python-modules/rarfile/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "markokr";
     repo = "rarfile";
diff --git a/pkgs/development/python-modules/ratarmount/default.nix b/pkgs/development/python-modules/ratarmount/default.nix
index 8cc31927bcf7..25e2be26c056 100644
--- a/pkgs/development/python-modules/ratarmount/default.nix
+++ b/pkgs/development/python-modules/ratarmount/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-cXm301LMEsiE1eKJO70gTy7asdZ5CKnKtxLinW2+iJ4=";
diff --git a/pkgs/development/python-modules/readmdict/default.nix b/pkgs/development/python-modules/readmdict/default.nix
index 9089bd1b44dd..b805f3f70539 100644
--- a/pkgs/development/python-modules/readmdict/default.nix
+++ b/pkgs/development/python-modules/readmdict/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "ffreemt";
     repo = "readmdict";
diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
index 46aa57ca12da..7cf6d6fea9ad 100644
--- a/pkgs/development/python-modules/redshift-connector/default.nix
+++ b/pkgs/development/python-modules/redshift-connector/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.1.8";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-redshift-python-driver";
diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 8c9810bdd5fa..e1807ec1162e 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2024.11.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-erFZsGPFKgMzyITkZ5+NeoURLuMHj+PZAEst2HVYVRk=";
diff --git a/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix b/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
index 17bb5a08a129..03c7bdc22616 100644
--- a/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
+++ b/pkgs/development/python-modules/repoze-sphinx-autointerface/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "repoze.sphinx.autointerface";
     inherit version;
diff --git a/pkgs/development/python-modules/requests-kerberos/default.nix b/pkgs/development/python-modules/requests-kerberos/default.nix
index 17ff2702c781..e16a2b338e85 100644
--- a/pkgs/development/python-modules/requests-kerberos/default.nix
+++ b/pkgs/development/python-modules/requests-kerberos/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.15.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "requests";
     repo = "requests-kerberos";
diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index ff8a9acd45d4..e78527177781 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "RIPE-NCC";
     repo = "ripe-atlas-cousteau";
diff --git a/pkgs/development/python-modules/riscof/default.nix b/pkgs/development/python-modules/riscof/default.nix
index c62052424d50..6eb49ef0d9d3 100644
--- a/pkgs/development/python-modules/riscof/default.nix
+++ b/pkgs/development/python-modules/riscof/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.25.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "riscv-software-src";
     repo = "riscof";
diff --git a/pkgs/development/python-modules/rki-covid-parser/default.nix b/pkgs/development/python-modules/rki-covid-parser/default.nix
index 655767690105..6d8209a468b6 100644
--- a/pkgs/development/python-modules/rki-covid-parser/default.nix
+++ b/pkgs/development/python-modules/rki-covid-parser/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.3.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "thebino";
     repo = "rki-covid-parser";
diff --git a/pkgs/development/python-modules/rpcq/default.nix b/pkgs/development/python-modules/rpcq/default.nix
index f7a1eac3d304..e311688b859b 100644
--- a/pkgs/development/python-modules/rpcq/default.nix
+++ b/pkgs/development/python-modules/rpcq/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "3.10.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "rpcq";
diff --git a/pkgs/development/python-modules/rsa/default.nix b/pkgs/development/python-modules/rsa/default.nix
index e6ae0e7fd61e..5011dabb063a 100644
--- a/pkgs/development/python-modules/rsa/default.nix
+++ b/pkgs/development/python-modules/rsa/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "4.9";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "sybrenstuvel";
     repo = "python-rsa";
diff --git a/pkgs/development/python-modules/ruyaml/default.nix b/pkgs/development/python-modules/ruyaml/default.nix
index e98c04b4fa7b..011fcfe43e4b 100644
--- a/pkgs/development/python-modules/ruyaml/default.nix
+++ b/pkgs/development/python-modules/ruyaml/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.91.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "pycontribs";
     repo = "ruyaml";
diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
index 3102568bcb82..23cd896e3fa4 100644
--- a/pkgs/development/python-modules/rx/default.nix
+++ b/pkgs/development/python-modules/rx/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "3.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   # Use fetchPypi to avoid the updater script to migrate it to `reactivex` which
   # is being developed in the same repository
   src = fetchPypi {
diff --git a/pkgs/development/python-modules/sacn/default.nix b/pkgs/development/python-modules/sacn/default.nix
index e87b2d144ceb..2246c7789602 100644
--- a/pkgs/development/python-modules/sacn/default.nix
+++ b/pkgs/development/python-modules/sacn/default.nix
@@ -10,8 +10,6 @@ buildPythonPackage rec {
   version = "1.11.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-FIs5yn891haHinCmK3QQ0JQICXfnhPimMC81LXOV4Oo=";
diff --git a/pkgs/development/python-modules/satel-integra/default.nix b/pkgs/development/python-modules/satel-integra/default.nix
index 2204e0cd9a37..33daec45251a 100644
--- a/pkgs/development/python-modules/satel-integra/default.nix
+++ b/pkgs/development/python-modules/satel-integra/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "0.3.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "c-soft";
     repo = "satel_integra";
diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
index 37a608515e7c..ef9ab5821429 100644
--- a/pkgs/development/python-modules/schema/default.nix
+++ b/pkgs/development/python-modules/schema/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.7.7";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-faVTq9KVihncJUfDiM3lM5izkZYXWpvlnqHK9asKGAc=";
diff --git a/pkgs/development/python-modules/seasonal/default.nix b/pkgs/development/python-modules/seasonal/default.nix
index c3810c8e0610..3adaa2a8f1f6 100644
--- a/pkgs/development/python-modules/seasonal/default.nix
+++ b/pkgs/development/python-modules/seasonal/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "welch";
     repo = "seasonal";
diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
index cda996c0ec91..d3256e82832b 100644
--- a/pkgs/development/python-modules/sendgrid/default.nix
+++ b/pkgs/development/python-modules/sendgrid/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "6.12.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = pname;
     repo = "sendgrid-python";
diff --git a/pkgs/development/python-modules/sepaxml/default.nix b/pkgs/development/python-modules/sepaxml/default.nix
index d1e12b2ae1fa..7b848d7c1938 100644
--- a/pkgs/development/python-modules/sepaxml/default.nix
+++ b/pkgs/development/python-modules/sepaxml/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "2.6.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "python-sepaxml";
diff --git a/pkgs/development/python-modules/setproctitle/default.nix b/pkgs/development/python-modules/setproctitle/default.nix
index e9aeda152d3e..86a25209272a 100644
--- a/pkgs/development/python-modules/setproctitle/default.nix
+++ b/pkgs/development/python-modules/setproctitle/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.3.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-yfMrlscAuzhPM/fPB5VLtgnTXdgnUs71f7LuCWhAkWk=";
diff --git a/pkgs/development/python-modules/setupmeta/default.nix b/pkgs/development/python-modules/setupmeta/default.nix
index 5a622073b990..7ecb42018d05 100644
--- a/pkgs/development/python-modules/setupmeta/default.nix
+++ b/pkgs/development/python-modules/setupmeta/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "3.8.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "codrsquad";
     repo = "setupmeta";
diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
index 8f24a4356252..99a1a7bedeed 100644
--- a/pkgs/development/python-modules/setuptools-rust/default.nix
+++ b/pkgs/development/python-modules/setuptools-rust/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "1.11.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "setuptools_rust";
     inherit version;
diff --git a/pkgs/development/python-modules/simple-di/default.nix b/pkgs/development/python-modules/simple-di/default.nix
index b8d32effc098..827497799c35 100644
--- a/pkgs/development/python-modules/simple-di/default.nix
+++ b/pkgs/development/python-modules/simple-di/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.1.5";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "simple_di";
     inherit version;
diff --git a/pkgs/development/python-modules/simplehound/default.nix b/pkgs/development/python-modules/simplehound/default.nix
index e9462acf1f07..dce1f0c2a8f7 100644
--- a/pkgs/development/python-modules/simplehound/default.nix
+++ b/pkgs/development/python-modules/simplehound/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "simplehound";
   version = "0.6";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "robmarkcole";
diff --git a/pkgs/development/python-modules/siosocks/default.nix b/pkgs/development/python-modules/siosocks/default.nix
index 5532b256346f..b99de7797cc3 100644
--- a/pkgs/development/python-modules/siosocks/default.nix
+++ b/pkgs/development/python-modules/siosocks/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
   version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uja79vWhPYOhhTUBIh+XpS4GnrYJy0/XpDXXQjnyHWM=";
diff --git a/pkgs/development/python-modules/sly/default.nix b/pkgs/development/python-modules/sly/default.nix
index 6087af1deee5..b8d924faf72e 100644
--- a/pkgs/development/python-modules/sly/default.nix
+++ b/pkgs/development/python-modules/sly/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.5";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-JR1CAV6FBxWK7CFk8GA130qCsDFM5kUPRX1xJedkkCQ=";
diff --git a/pkgs/development/python-modules/smart-meter-texas/default.nix b/pkgs/development/python-modules/smart-meter-texas/default.nix
index 85e94d6c6244..ed91fbf30e9f 100644
--- a/pkgs/development/python-modules/smart-meter-texas/default.nix
+++ b/pkgs/development/python-modules/smart-meter-texas/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.5.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "grahamwetzler";
     repo = "smart-meter-texas";
diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
index 5f7347eb04b3..593926052e55 100644
--- a/pkgs/development/python-modules/smbus2/default.nix
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.5.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "kplindegaard";
     repo = "smbus2";
diff --git a/pkgs/development/python-modules/soco/default.nix b/pkgs/development/python-modules/soco/default.nix
index bc547c7101ce..55afe4c3b477 100644
--- a/pkgs/development/python-modules/soco/default.nix
+++ b/pkgs/development/python-modules/soco/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage rec {
   version = "0.30.10";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "SoCo";
     repo = "SoCo";
diff --git a/pkgs/development/python-modules/solo-python/default.nix b/pkgs/development/python-modules/solo-python/default.nix
index 99eff0c3f0ef..bdc970850c72 100644
--- a/pkgs/development/python-modules/solo-python/default.nix
+++ b/pkgs/development/python-modules/solo-python/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "0.1.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "solokeys";
     repo = "solo-python";
diff --git a/pkgs/development/python-modules/spacy/lookups-data.nix b/pkgs/development/python-modules/spacy/lookups-data.nix
index 3e1e024350d8..90abf7953d1f 100644
--- a/pkgs/development/python-modules/spacy/lookups-data.nix
+++ b/pkgs/development/python-modules/spacy/lookups-data.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.5";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "spacy-lookups-data";
diff --git a/pkgs/development/python-modules/sphinx-jinja/default.nix b/pkgs/development/python-modules/sphinx-jinja/default.nix
index 7627dddd4ba5..fd1930825067 100644
--- a/pkgs/development/python-modules/sphinx-jinja/default.nix
+++ b/pkgs/development/python-modules/sphinx-jinja/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "2.0.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xiMrWaiUE5dwvh3G0LAKN55CiM54FXkE4fhHPeo+Bxg=";
diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
index d7a5b5a18507..817a2097a869 100644
--- a/pkgs/development/python-modules/srsly/default.nix
+++ b/pkgs/development/python-modules/srsly/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "2.5.1";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-qxtL9s8+Kdoj2uBJPdFRf7eHB1IGUSNRQhuJtPwnx34=";
diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
index f13df2d784dd..5290e23caf98 100644
--- a/pkgs/development/python-modules/staticjinja/default.nix
+++ b/pkgs/development/python-modules/staticjinja/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "5.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   # No tests in pypi
   src = fetchFromGitHub {
     owner = "staticjinja";
diff --git a/pkgs/development/python-modules/streaming-form-data/default.nix b/pkgs/development/python-modules/streaming-form-data/default.nix
index 95fa920e8fdf..1ff797d6000e 100644
--- a/pkgs/development/python-modules/streaming-form-data/default.nix
+++ b/pkgs/development/python-modules/streaming-form-data/default.nix
@@ -12,7 +12,6 @@ buildPythonPackage rec {
   pname = "streaming-form-data";
   version = "1.13.0";
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "siddhantgoel";
diff --git a/pkgs/development/python-modules/streamlabswater/default.nix b/pkgs/development/python-modules/streamlabswater/default.nix
index 6ca91eaa33ca..2dc182ab989f 100644
--- a/pkgs/development/python-modules/streamlabswater/default.nix
+++ b/pkgs/development/python-modules/streamlabswater/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-kXG0Wg3PVryMBQ9RMMtEzudMiwVQq7Ikw2OK7JcBojA=";
diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index d1dec1faaa66..efb33818c9c1 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage {
   inherit (subunit) name src meta;
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace "version=VERSION" 'version="${subunit.version}"'
diff --git a/pkgs/development/python-modules/sunwatcher/default.nix b/pkgs/development/python-modules/sunwatcher/default.nix
index 0fcac2bfb205..4bbe28c7101c 100644
--- a/pkgs/development/python-modules/sunwatcher/default.nix
+++ b/pkgs/development/python-modules/sunwatcher/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.2.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "0swmvmmbfb914k473yv3fc4zizy2abq2qhd7h6lixli11l5wfjxv";
diff --git a/pkgs/development/python-modules/svgwrite/default.nix b/pkgs/development/python-modules/svgwrite/default.nix
index 24bb2622ecc1..c0572027c436 100644
--- a/pkgs/development/python-modules/svgwrite/default.nix
+++ b/pkgs/development/python-modules/svgwrite/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage rec {
   };
 
   # svgwrite requires Python 3.6 or newer
-  disabled = pythonOlder "3.6";
 
   nativeCheckInputs = [ pytestCheckHook ];
 
diff --git a/pkgs/development/python-modules/swspotify/default.nix b/pkgs/development/python-modules/swspotify/default.nix
index 7ed844e91d6a..aaa86043a4b7 100644
--- a/pkgs/development/python-modules/swspotify/default.nix
+++ b/pkgs/development/python-modules/swspotify/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "1.2.3";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "SwagLyrics";
     repo = "SwSpotify";
diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
index e5671d5c08e8..1d08ddcf0faa 100644
--- a/pkgs/development/python-modules/takethetime/default.nix
+++ b/pkgs/development/python-modules/takethetime/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
     hash = "sha256-2+MEU6G1lqOPni4/qOGtxa8tv2RsoIN61cIFmhb+L/k=";
   };
 
-  disabled = pythonOlder "3.6";
-
   # all tests are timing dependent
   doCheck = false;
 
diff --git a/pkgs/development/python-modules/tcxreader/default.nix b/pkgs/development/python-modules/tcxreader/default.nix
index 6ff283568411..e1e64b1ec35a 100644
--- a/pkgs/development/python-modules/tcxreader/default.nix
+++ b/pkgs/development/python-modules/tcxreader/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "0.4.11";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "alenrajsp";
     repo = "tcxreader";
diff --git a/pkgs/development/python-modules/tenacity/default.nix b/pkgs/development/python-modules/tenacity/default.nix
index 39d0ab9086f2..94ec2277f693 100644
--- a/pkgs/development/python-modules/tenacity/default.nix
+++ b/pkgs/development/python-modules/tenacity/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "9.1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-EWnTdsKX5944jRi0SBdg1Hiw6Zp3fK06nIblVvS2l8s=";
diff --git a/pkgs/development/python-modules/tensorboard-data-server/default.nix b/pkgs/development/python-modules/tensorboard-data-server/default.nix
index ef0662c4c2da..7e1dba16bedd 100644
--- a/pkgs/development/python-modules/tensorboard-data-server/default.nix
+++ b/pkgs/development/python-modules/tensorboard-data-server/default.nix
@@ -9,7 +9,6 @@ buildPythonPackage rec {
   pname = "tensorboard-data-server";
   version = "0.7.2";
   format = "wheel";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "tensorboard_data_server";
diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
index 013291df0f46..cbc07e9c0032 100644
--- a/pkgs/development/python-modules/testbook/default.nix
+++ b/pkgs/development/python-modules/testbook/default.nix
@@ -17,8 +17,6 @@ buildPythonPackage rec {
   version = "0.4.2";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "nteract";
     repo = "testbook";
diff --git a/pkgs/development/python-modules/tgcrypto/default.nix b/pkgs/development/python-modules/tgcrypto/default.nix
index 7e64bdf01990..e58ffc724b03 100644
--- a/pkgs/development/python-modules/tgcrypto/default.nix
+++ b/pkgs/development/python-modules/tgcrypto/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   pname = "tgcrypto";
   version = "1.2.5";
 
-  disabled = pythonOlder "3.6";
-
   format = "pyproject";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/threadpoolctl/default.nix b/pkgs/development/python-modules/threadpoolctl/default.nix
index 11724165b2b2..1adb4694f783 100644
--- a/pkgs/development/python-modules/threadpoolctl/default.nix
+++ b/pkgs/development/python-modules/threadpoolctl/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
   pname = "threadpoolctl";
   version = "3.6.0";
 
-  disabled = pythonOlder "3.6";
   format = "pyproject";
 
   src = fetchFromGitHub {
diff --git a/pkgs/development/python-modules/thriftpy2/default.nix b/pkgs/development/python-modules/thriftpy2/default.nix
index db5292a9f5d6..3ee5eb92e402 100644
--- a/pkgs/development/python-modules/thriftpy2/default.nix
+++ b/pkgs/development/python-modules/thriftpy2/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Thriftpy";
     repo = "thriftpy2";
diff --git a/pkgs/development/python-modules/tidyexc/default.nix b/pkgs/development/python-modules/tidyexc/default.nix
index 71e62e6d8a94..03d4a53437c2 100644
--- a/pkgs/development/python-modules/tidyexc/default.nix
+++ b/pkgs/development/python-modules/tidyexc/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.10.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "1gl1jmihafawg7hvnn4xb20vd2x5qpvca0m1wr2gk0m2jj42yiq6";
diff --git a/pkgs/development/python-modules/timeslot/default.nix b/pkgs/development/python-modules/timeslot/default.nix
index e8e1673b14a0..2e97dd99c30b 100644
--- a/pkgs/development/python-modules/timeslot/default.nix
+++ b/pkgs/development/python-modules/timeslot/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage {
 
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   nativeBuildInputs = [ poetry-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index ae02585f8ba0..81263ffd8ae1 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "25.06.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "almarklein";
     repo = "timetagger";
diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
index d6f257dfa9ad..979acaa5124d 100644
--- a/pkgs/development/python-modules/torpy/default.nix
+++ b/pkgs/development/python-modules/torpy/default.nix
@@ -13,8 +13,6 @@ buildPythonPackage rec {
   version = "1.1.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "torpyorg";
     repo = "torpy";
diff --git a/pkgs/development/python-modules/traits/default.nix b/pkgs/development/python-modules/traits/default.nix
index 016025ca3f84..ae7fdeefda4c 100644
--- a/pkgs/development/python-modules/traits/default.nix
+++ b/pkgs/development/python-modules/traits/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "7.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-pWNRWAnLORGXXeWlQgmFXwtv23ymkSpegd4mUp9wQow=";
diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
index f23f6e22eb07..756cc04bfa44 100644
--- a/pkgs/development/python-modules/trectools/default.nix
+++ b/pkgs/development/python-modules/trectools/default.nix
@@ -21,8 +21,6 @@ buildPythonPackage {
   version = "0.0.50";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "joaopalotti";
     repo = "trectools";
diff --git a/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix b/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix
index cf8c96e1b143..364dbf8f5159 100644
--- a/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix
+++ b/pkgs/development/python-modules/tuya-iot-py-sdk/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "0.6.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "tuya";
     repo = "tuya-iot-python-sdk";
diff --git a/pkgs/development/python-modules/twinkly-client/default.nix b/pkgs/development/python-modules/twinkly-client/default.nix
index 4f348b29a0ee..6a4987b1352a 100644
--- a/pkgs/development/python-modules/twinkly-client/default.nix
+++ b/pkgs/development/python-modules/twinkly-client/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.0.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-F/N6yMOvLHIfXvPyR7z3P/Rlh79OvCbvEiNwClLSLl8=";
diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 678392a3c3fa..31e54a659cc3 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -58,8 +58,6 @@ buildPythonPackage rec {
   version = "24.11.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     extension = "tar.gz";
diff --git a/pkgs/development/python-modules/ubelt/default.nix b/pkgs/development/python-modules/ubelt/default.nix
index 9c501d0e5594..2feb019870ec 100644
--- a/pkgs/development/python-modules/ubelt/default.nix
+++ b/pkgs/development/python-modules/ubelt/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "1.3.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "Erotemic";
     repo = "ubelt";
diff --git a/pkgs/development/python-modules/ukkonen/default.nix b/pkgs/development/python-modules/ukkonen/default.nix
index 2a094b6c645a..31fdfabba110 100644
--- a/pkgs/development/python-modules/ukkonen/default.nix
+++ b/pkgs/development/python-modules/ukkonen/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "1.0.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "ukkonen";
diff --git a/pkgs/development/python-modules/uonet-request-signer-hebe/default.nix b/pkgs/development/python-modules/uonet-request-signer-hebe/default.nix
index 3e8fc7fc5f2f..269a20abcdc4 100644
--- a/pkgs/development/python-modules/uonet-request-signer-hebe/default.nix
+++ b/pkgs/development/python-modules/uonet-request-signer-hebe/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "0.1.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "fidopnpAt5CXPsLbx+V8wrJCQQ/WIO6AqxpsYLDv8qM=";
diff --git a/pkgs/development/python-modules/uritemplate/default.nix b/pkgs/development/python-modules/uritemplate/default.nix
index 1d757d4134a7..3c8b1e9c8107 100644
--- a/pkgs/development/python-modules/uritemplate/default.nix
+++ b/pkgs/development/python-modules/uritemplate/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage rec {
   version = "4.1.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-Q0bt/Fw7efaUvM1tYJmjIrvrYo2/LNhu6lWkVs5RJPA=";
diff --git a/pkgs/development/python-modules/us/default.nix b/pkgs/development/python-modules/us/default.nix
index aca1f00c6898..34177996fa09 100644
--- a/pkgs/development/python-modules/us/default.nix
+++ b/pkgs/development/python-modules/us/default.nix
@@ -16,8 +16,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-yyI+hTk9zFFx6tDdISutxH+WZ7I3AP6j5+pfMQ1UUzg=";
diff --git a/pkgs/development/python-modules/vulcan-api/default.nix b/pkgs/development/python-modules/vulcan-api/default.nix
index 1af45db9e138..d955d8469db4 100644
--- a/pkgs/development/python-modules/vulcan-api/default.nix
+++ b/pkgs/development/python-modules/vulcan-api/default.nix
@@ -20,8 +20,6 @@ buildPythonPackage rec {
   version = "2.4.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "kapi2289";
     repo = "vulcan-api";
diff --git a/pkgs/development/python-modules/webtest/default.nix b/pkgs/development/python-modules/webtest/default.nix
index 1759284570c1..11e6863f24a9 100644
--- a/pkgs/development/python-modules/webtest/default.nix
+++ b/pkgs/development/python-modules/webtest/default.nix
@@ -19,8 +19,6 @@ buildPythonPackage rec {
   version = "3.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-lHeNGaN+Wr1ziNrU2Th0QQ7M7VOhc5qOX/Lby6HPwMQ=";
diff --git a/pkgs/development/python-modules/webthing/default.nix b/pkgs/development/python-modules/webthing/default.nix
index 4f4ede0e8ba1..836b70ab7513 100644
--- a/pkgs/development/python-modules/webthing/default.nix
+++ b/pkgs/development/python-modules/webthing/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "0.15.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "WebThingsIO";
     repo = "webthing-python";
diff --git a/pkgs/development/python-modules/wiffi/default.nix b/pkgs/development/python-modules/wiffi/default.nix
index 82cac0cc61d2..72c703552efa 100644
--- a/pkgs/development/python-modules/wiffi/default.nix
+++ b/pkgs/development/python-modules/wiffi/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.1.2";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "mampfes";
     repo = "python-wiffi";
diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
index 9c589fd060e8..9ca25f70bcee 100644
--- a/pkgs/development/python-modules/withings-api/default.nix
+++ b/pkgs/development/python-modules/withings-api/default.nix
@@ -18,8 +18,6 @@ buildPythonPackage rec {
   version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "vangorra";
     repo = "python_withings_api";
diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index fbcc080390ae..3ad9f059c1a9 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "6.1.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "rocky";
     repo = "python-xdis";
diff --git a/pkgs/development/python-modules/yamale/default.nix b/pkgs/development/python-modules/yamale/default.nix
index 6f386f1ccec5..7f2130340a89 100644
--- a/pkgs/development/python-modules/yamale/default.nix
+++ b/pkgs/development/python-modules/yamale/default.nix
@@ -14,8 +14,6 @@ buildPythonPackage rec {
   version = "6.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "23andMe";
     repo = "yamale";
diff --git a/pkgs/development/python-modules/youtube-search-python/default.nix b/pkgs/development/python-modules/youtube-search-python/default.nix
index 325b541fa7f4..ce7057e88864 100644
--- a/pkgs/development/python-modules/youtube-search-python/default.nix
+++ b/pkgs/development/python-modules/youtube-search-python/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "1.6.6";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-RWjR12ns1+tLuDZfBO7G42TF9w7sezdl9UPa67E1/PU=";
diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
index fe144dddf8a2..020cc6559b64 100644
--- a/pkgs/development/python-modules/zeep/default.nix
+++ b/pkgs/development/python-modules/zeep/default.nix
@@ -32,8 +32,6 @@ buildPythonPackage rec {
   version = "4.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "mvantellingen";
     repo = "python-zeep";
diff --git a/pkgs/development/python-modules/zict/default.nix b/pkgs/development/python-modules/zict/default.nix
index b2305bc243fd..60116ab2c238 100644
--- a/pkgs/development/python-modules/zict/default.nix
+++ b/pkgs/development/python-modules/zict/default.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.0.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-4yHiY7apeq/AeQw8+zwEZWtwZuZzjDf//MqV2APJ+6U=";
diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
index 68b38c51aebf..7fccec1d831a 100644
--- a/pkgs/servers/mail/mailman/package.nix
+++ b/pkgs/servers/mail/mailman/package.nix
@@ -15,8 +15,6 @@ buildPythonPackage rec {
   version = "3.3.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-GblXI6IwkLl+V1gEbMAe1baVyZOHMaYaYITXcTkp2Mo=";
diff --git a/pkgs/servers/monitoring/alerta/client.nix b/pkgs/servers/monitoring/alerta/client.nix
index e519085ba510..c3206de9ce86 100644
--- a/pkgs/servers/monitoring/alerta/client.nix
+++ b/pkgs/servers/monitoring/alerta/client.nix
@@ -25,8 +25,6 @@ python3.pkgs.buildPythonApplication rec {
 
   doCheck = false;
 
-  disabled = python3.pythonOlder "3.6";
-
   meta = with lib; {
     homepage = "https://alerta.io";
     description = "Alerta Monitoring System command-line interface";
diff --git a/pkgs/tools/filesystems/ceph/old-python-packages/cryptography.nix b/pkgs/tools/filesystems/ceph/old-python-packages/cryptography.nix
index 38d7e112fa61..09acd270231a 100644
--- a/pkgs/tools/filesystems/ceph/old-python-packages/cryptography.nix
+++ b/pkgs/tools/filesystems/ceph/old-python-packages/cryptography.nix
@@ -34,7 +34,6 @@ buildPythonPackage rec {
   pname = "cryptography";
   version = "40.0.1"; # Also update the hash in vectors.nix
   format = "setuptools";
-  disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/tools/networking/apc-temp-fetch/default.nix b/pkgs/tools/networking/apc-temp-fetch/default.nix
index 9abd00897025..adde6c78fb04 100644
--- a/pkgs/tools/networking/apc-temp-fetch/default.nix
+++ b/pkgs/tools/networking/apc-temp-fetch/default.nix
@@ -12,8 +12,6 @@ buildPythonApplication rec {
   version = "0.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchPypi {
     pname = "APC-Temp-fetch";
     inherit version;
